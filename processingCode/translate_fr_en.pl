#!/usr/bin/perl

# This will read in the tex file and translate 

use strict;
use warnings;

use Path::Tiny;
use autodie; # die if problem reading or writing a file

# Load up the dictionary file into a hash
my $dir_dict = path("../../conversions/dictcc");
my $file_dict = $dir_dict->child("final_fr_en_dict_test.txt");

# openr_utf8() returns an IO::File object to read from
# with a UTF-8 decoding layer
my $file_handle_dict = $file_dict->openr_utf8();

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

###print "the hash:\n";
###print $fr_en_dict{"(avec)"}[0], 'End', "\n";
###print $fr_en_dict{"(bien)"}[0], 'End', "\n";
###print "\n";

# Load the .tex file to be translated.
my $dir = path("../../conversions/latex_processed"); 
my $file = $dir->child("lebesgue_hocr_test_snip.tex");

# Open .tex file that is the output.
my $file_out = $dir->child("lebesgue_hocr_test_snip_translated.tex"); 

# openr_utf8() returns an IO::File object to read from
# with a UTF-8 decoding layer
my $file_handle = $file->openr_utf8();

# open file to write translation
### my $file_handle_out = $file_out->openw_utf8();

# Read in line at a time
while( my $line = $file_handle->getline() ) {
  if($line =~ m/LR\{/g) {
        print $line;
        my $sub_line = substr $line, pos($line), -2; 
        print $sub_line, "End\n";

# Remove whitespace, periods, commas, closing braces

        $sub_line =~ s/\s+//;
        $sub_line =~ s/\.+//;
        $sub_line =~ s/\,+//;
###        $sub_line =~ s/\}+//;

        print "Post clean:\n";
        print $sub_line, "End\n";
 

# Find the French word located on a line with a LR suffix
# Look up the English equivalent if it exists, otherwise leave the existing word.

        if( exists($fr_en_dict{$sub_line})  ) {
            print "English translation:\n";
            print $fr_en_dict{$sub_line}[0], "\n";
        } else {
            print "no change\n";
###            print $line;
        } 

    }
    else # line to be echoed with no processing if not a word to be translated.
    {
       print $line;
    }
}
