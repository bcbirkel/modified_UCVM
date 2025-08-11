#!/bin/bash

# These are just steps I took iun configuring doxygen for this project!

# First, make a default doxygen configuration file: default name is doxyfile
doxygen -g 

# Most importantly, UCVM is written in C so I have optimized the documentation as such

# The most important parameters to edit are:
#(1) INPUT - directories containing the source and header files
#(2) FILE_PATTERNS - for the source codes and headers you want to parse
#(3) RECURSIVE - for recursive parsing of a source tree
#(4) EXCLUDE and EXCLUDE_PATTERNS - to further fine tune the list of files that is parsed
#NOTE: Any other extension is not parsed unless it is added to FILE_PATTERNS and the appropiate EXTENSION_MAPPING is set
#EXTRACT_ALL
#SOURCE_BROWSER
#INLINE SOURCES
#OUTPUT_DIRECTORY
#[HTML, RTF, LATEX, XML, MAN, DOCBOOK]_OUTPUT - format-specific directory
# For making the call graphs, I think I need
# HAVE_DOT 
# EXTRACT ALL
# EXTRACT_PRIVATE
# EXTRACT_STATIC
# CALL_GRAPH


# After setting the parameters, run run_doxygen.sh to generate doc.
