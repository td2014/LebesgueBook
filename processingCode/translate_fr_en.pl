#!/usr/bin/perl

# This will read in the tex file and translate 


use strict;
use warnings;

use Path::Tiny;
use autodie; # die if problem reading or writing a file

my $dir = path("../../conversions/latex_processed"); # current directory

my $file = $dir->child("lebesgue_hocr_test_snip.tex");

# Read in the entire contents of a file
my $content = $file->slurp_utf8();

# openr_utf8() returns an IO::File object to read from
# with a UTF-8 decoding layer
my $file_handle = $file->openr_utf8();

# Read in line at a time
while( my $line = $file_handle->getline() ) {
  if($line =~ m/LR\{/) {
        print $line;
  }
# Find the French word located on a line with a LR suffix

# Look up the English equivalent if it exists, otherwise leave the existing word.


}
