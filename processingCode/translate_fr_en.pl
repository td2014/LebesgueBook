#!/usr/bin/perl

# This will read in the tex file and translate 

use strict;
use warnings;

use Path::Tiny;
use autodie; # die if problem reading or writing a file

# Load up the dictionary file into a hash
my $dir_dict = path("../../conversions/dictcc");
my $file_dict = $dir_dict->child("final_fr_en_dict_test.txt");

# Read in the entire contents of a file
###my %fr_en_dict = $file_dict->slurp_utf8();
my %fr_en_dict = ("fruit", "1", "car", "2");
###use Text::CSV::Hashify;
###$fr_en_dict = hashify($file_dict, 'primary_key');

# openr_utf8() returns an IO::File object to read from
# with a UTF-8 decoding layer
my $file_handle_dict = $file_dict->openr_utf8();

# Define the dictionary hash
###my %fr_en_dict;

# Read in line at a time
while( my $line_dict = $file_handle_dict->getline() ) {
my @dict_split = split(/:/, $line_dict);
###  if($line_dict =~ m/LR\{/) {
         my ( $fr_en_dict, @values) = ($dict_split[0],$dict_split[1]) ;
         $fr_en_dict{$fr_en_dict} = \@values;
###         print %fr_en_dict;
###         print $line_dict;
         print "\n";
###         print $dict_split[0], ' = ', $dict_split[1];
###  }
}

print "the hash:\n";
###print $fr_en_dict{"fruit"};
print $fr_en_dict{"(avec) "}[0], 'end';
print $fr_en_dict{"(bien) "}[0], 'end';
###print keys %fr_en_dict;
###print values %fr_en_dict;
print "\n";
###print "-----\n";
###print "\n";

# Load the .tex file to be processed.
my $dir = path("../../conversions/latex_processed"); 
my $file = $dir->child("lebesgue_hocr_test_snip.tex");

# Read in the entire contents of a file
### my $content = $file->slurp_utf8();

# openr_utf8() returns an IO::File object to read from
# with a UTF-8 decoding layer
my $file_handle = $file->openr_utf8();

# Read in line at a time
###while( my $line = $file_handle->getline() ) {
###  if($line =~ m/LR\{/) {
###        print $line;
###  }
# Find the French word located on a line with a LR suffix

# Look up the English equivalent if it exists, otherwise leave the existing word.

###}
