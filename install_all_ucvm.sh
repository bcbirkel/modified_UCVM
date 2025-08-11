#!/bin/bash

# set full path to installation directory, e.g., 
prefix="/Users/rajala/ucvm-20.6.0"

# set full path to current directory, e.g., 
current_dir="/Users/rajala/Documents/git/Development/UCVMC_SciAdv"

# make directories
mkdir -p $prefix
mkdir -p $prefix/work
mkdir -p $prefix/lib

# Install libraries
# euclid3
mkdir -p ./work/lib/euclid3
tar zxvf ./work/lib/euclid3-1.3.tar.gz -C ./work/lib/euclid3 --strip 1
cd ./work/lib/euclid3
aclocal
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/lib/euclid3
make clean
make
make install
cd $current_dir

# proj.4
mkdir -p ./work/lib/proj-5
tar zxvf ./work/lib/proj-5.0.0.tar.gz -C ./work/lib/proj-5 --strip 1
cd ./work/lib/proj-5
./configure --prefix=$prefix/lib/proj-5 --with-jni=no
make clean
make
make install
cd $current_dir

# fftw
mkdir -p ./work/lib/fftw
tar zxvf ./work/lib/fftw-3.3.3.tar.gz -C ./work/lib/fftw --strip 1
cd ./work/lib/fftw
aclocal -I m4
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/lib/fftw --enable-fortran=no
make clean
make
make install
cd $current_dir

# blend
mkdir -p ./work/lib/blend
tar zxvf ./work/lib/blend-1.0.tar.gz -C ./work/lib/blend --strip 1
cd ./work/lib/blend
aclocal
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/lib/blend
make clean
make
make install
cd $current_dir

# install models

# cvmh
mkdir -p ./work/model/cvmh1511
tar zxvf ./work/model/cvmh-15.1.1.tar.gz -C ./work/model/cvmh1511 --strip 2
cd ./work/model/cvmh1511
aclocal -I m4
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/model/cvmh1511
make clean
make
make install
cd $current_dir

# cv
mkdir -p ./work/model/cv
tar zxvf ./work/model/cv.tar.gz -C ./work/model/cv --strip 2
cd ./work/model/cv
aclocal
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/model/cv --with-etree-lib-path=$prefix/lib/euclid3/lib --with-etree-include-path=$prefix/lib/euclid3/include --with-proj4-lib-path=$prefix/lib/proj-5/lib --with-proj4-include-path=$prefix/lib/proj-5/include --with-blend-lib-path=$prefix/lib/blend/lib --with-blend-include-path=$prefix/lib/blend/include
make clean
make
make install
cd $current_dir

# iv
mkdir -p ./work/model/iv
tar zxvf ./work/model/iv.tar.gz -C ./work/model/iv --strip 2
cd ./work/model/iv
aclocal
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/model/iv --with-etree-lib-path=$prefix/lib/euclid3/lib --with-etree-include-path=$prefix/lib/euclid3/include --with-proj4-lib-path=$prefix/lib/proj-5/lib --with-proj4-include-path=$prefix/lib/proj-5/include --with-blend-lib-path=$prefix/lib/blend/lib --with-blend-include-path=$prefix/lib/blend/include
make clean
make
make install
cd $current_dir

# cvms5
mkdir -p ./work/model/cvms5
tar zxvf ./work/model/cvms5.tar.gz -C ./work/model/cvms5 --strip 2
cd ./work/model/cvms5
aclocal
automake --add-missing --force-missing
autoconf
./configure --prefix=$prefix/model/cvms5 --with-etree-lib-path=$prefix/lib/euclid3/lib --with-etree-include-path=$prefix/lib/euclid3/include --with-proj4-lib-path=$prefix/lib/proj-5/lib --with-proj4-include-path=$prefix/lib/proj-5/include
make clean
make
make install
cd $current_dir

# install ucvm
# ucvm
aclocal -I ./m4
automake --add-missing --force-missing
autoconf
./configure --with-etree-include-path=$prefix/lib/euclid3/include --with-etree-lib-path=$prefix/lib/euclid3/lib --with-proj4-include-path=$prefix/lib/proj-5/include --with-proj4-lib-path=$prefix/lib/proj-5/lib --with-blend-include-path=$prefix/lib/blend/include --with-blend-lib-path=$prefix/lib/blend/lib --with-fftw-include-path=$prefix/lib/fftw/include --with-fftw-lib-path=$prefix/lib/fftw/lib --enable-model-cvmh --with-cvmh-include-path=$prefix/model/cvmh1511/include --with-cvmh-lib-path=$prefix/model/cvmh1511/lib --with-gctpc-lib-path=$prefix/model/cvmh1511/lib --with-cvmh-model-path=$prefix/model/cvmh1511/model --enable-model-cv --with-cv-lib-path=$prefix/model/cv/lib --with-cv-include-path=$prefix/model/cv/include --enable-model-iv --with-iv-lib-path=$prefix/model/iv/lib --with-iv-include-path=$prefix/model/iv/include --enable-model-cvms5 --with-cvms5-lib-path=$prefix/model/cvms5/lib --with-cvms5-include-path=$prefix/model/cvms5/include --prefix=$prefix
make clean--prefix=$prefix
make clean--prefix=$prefix 
make clean
make
make install