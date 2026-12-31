#!/usr/bin/perl -CSDA
# The option -CSDA treats input and output as UTF-8.
# from:
# https://blog.ostermiller.org/perl-wide-character-in-print/?unapproved=12114&moderation-hash=f9f5fff5be679db6106cd78fa2335dd6#comment-12114
#

# This will read in the tex file and translate 

use strict;
use warnings;

use Path::Tiny;
use autodie; # die if problem reading or writing a file

# Load up the dictionary file into a hash
my $dir_dict = path("../../conversions/dictcc");
my $file_dict = $dir_dict->child("final_fr_en_dict.txt");
open(my $file_handle_dict, "<", $file_dict ) or die "Could not open file: $!"; 

# Define the dictionary hash
my %fr_en_dict;

# Read in line at a time
while( my $line_dict = $file_handle_dict->getline() ) {

# Get rid of trailing newline
    chomp($line_dict);

    my @dict_split = split(/:/, $line_dict);
    my $fr_word = $dict_split[0];
    my $en_word = $dict_split[1];

# Get rid of trailing whitespace
    $fr_word =~ s/\s+$//;
 
# Get rid of leading whitespace
    $en_word =~ s/^\s+//;

# Populate hash variable
    my ( $fr_en_dict, @values) = ( $fr_word, $en_word ) ;
    $fr_en_dict{$fr_en_dict} = \@values;
}

close ( $file_handle_dict);

# Load the .tex file to be translated.
my $dir = path("../../conversions/latex_processed");
my $file_to_translate = "lebesgue_hocr_test_snip"; 
my $file = $dir->child($file_to_translate.".tex");
open(my $file_handle, "<", $file ) or die "Could not open file: $!"; 

# Open .tex file that is the output.
my $file_output_translate = $file_to_translate."_translated.tex"; 
my $file_out = $dir->child($file_output_translate); 
open(my $file_out_handle, ">", $file_out ) or die "Could not open file: $!"; 

# Read in line at a time
while( my $line = $file_handle->getline() ) {
    if($line =~ /LR\{/g ) {

# Where is end of word.

        my $backoff = -2;

# closing brace-space-closing brace
    
        if ( $line =~ /\}\s\}$/ ) {
            print "two closing braces with space in between detected: ", $line, "\n";
            $backoff = -4;
        } 

        my $sub_line = substr $line, pos($line), $backoff; 
        my $line_prefix = substr $line, 0, pos($line);

# Remove whitespace, periods, commas, closing braces

        my $period_flag = 0;
        my $comma_flag = 0;

# whitespace
        $sub_line =~ s/\s+//;

# period
        if ( $sub_line =~ /\.+$/ ) {
            $sub_line =~ s/\.+//;
###        print "period at end of line detected \n";
            $period_flag=1;
###        print $sub_line, "\n";
        }

# comma
        if ( $sub_line =~ /\,+$/ ) {
            $sub_line =~ s/\,+//;
###        print "comma at end of line detected \n";
            $comma_flag=1;
###        print $sub_line, "\n";
        }


# Find the French word located on a line with a LR suffix
# Look up the English equivalent if it exists, otherwise leave the existing word.

        if( exists($fr_en_dict{$sub_line})  ) {
            print $file_out_handle $line_prefix, $fr_en_dict{$sub_line}[0];
            if ( $period_flag==1 ) {
            print $file_out_handle ".";
            }
            if ( $comma_flag==1 ) {
            print $file_out_handle ",";
            }
            print $file_out_handle " }\n";
        } else {
            print $file_out_handle $line;
        } 

    }
    else # line to be echoed with no processing if not a word to be translated.
    {
       print $file_out_handle $line;
    }
}

close( $file_handle );
close( $file_out_handle );

#
# End of code
#
