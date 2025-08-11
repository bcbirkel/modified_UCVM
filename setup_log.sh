mkdir "-p" "./work/lib/euclid3"
tar "zxvf" "./work/lib/euclid3-1.3.tar.gz" "-C" "./work/lib/euclid3" "--strip" "1"
cd "./work/lib/euclid3"
aclocal
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/lib/euclid3"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/lib/proj-5"
tar "zxvf" "./work/lib/proj-5.0.0.tar.gz" "-C" "./work/lib/proj-5" "--strip" "1"
cd "./work/lib/proj-5"
./configure "--prefix=/Users/rajala/ucvm-19.4.1/lib/proj-5" "--with-jni=no"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/lib/fftw"
tar "zxvf" "./work/lib/fftw-3.3.3.tar.gz" "-C" "./work/lib/fftw" "--strip" "1"
cd "./work/lib/fftw"
aclocal "-I" "m4"
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/lib/fftw" "--enable-fortran=no"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/model/cv"
tar "zxvf" "./work/model/cv.tar.gz" "-C" "./work/model/cv" "--strip" "2"
cd "./work/model/cv"
aclocal
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/model/cv" "--with-etree-lib-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/lib" "--with-etree-include-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/include" "--with-proj4-lib-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/lib" "--with-proj4-include-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/include"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/model/cvmh1511"
tar "zxvf" "./work/model/cvmh-15.1.1.tar.gz" "-C" "./work/model/cvmh1511" "--strip" "2"
cd "./work/model/cvmh1511"
aclocal "-I" "m4"
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/model/cvmh1511"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/model/iv"
tar "zxvf" "./work/model/iv.tar.gz" "-C" "./work/model/iv" "--strip" "2"
cd "./work/model/iv"
aclocal
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/model/iv" "--with-etree-lib-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/lib" "--with-etree-include-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/include" "--with-proj4-lib-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/lib" "--with-proj4-include-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/include"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
mkdir "-p" "./work/model/cvms5"
tar "zxvf" "./work/model/cvms5.tar.gz" "-C" "./work/model/cvms5" "--strip" "2"
cd "./work/model/cvms5"
aclocal
automake "--add-missing" "--force-missing"
autoconf
./configure "--prefix=/Users/rajala/ucvm-19.4.1/model/cvms5" "--with-etree-lib-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/lib" "--with-etree-include-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/include" "--with-proj4-lib-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/lib" "--with-proj4-include-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/include"
make "clean"
make
make "install"
cd "/Users/rajala/Documents/git/Development/UCVMC"
aclocal "-I" "./m4"
automake "--add-missing" "--force-missing"
autoconf
./configure "--with-etree-include-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/include" "--with-etree-lib-path=/Users/rajala/ucvm-19.4.1/lib/euclid3/lib" "--with-proj4-include-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/include" "--with-proj4-lib-path=/Users/rajala/ucvm-19.4.1/lib/proj-5/lib" "--with-fftw-include-path=/Users/rajala/ucvm-19.4.1/lib/fftw/include" "--with-fftw-lib-path=/Users/rajala/ucvm-19.4.1/lib/fftw/lib" "--enable-model-cvms5" "--with-cvms5-lib-path=/Users/rajala/ucvm-19.4.1/model/cvms5/lib" "--with-cvms5-include-path=/Users/rajala/ucvm-19.4.1/model/cvms5/include" "--enable-model-cvmh" "--with-cvmh-include-path=/Users/rajala/ucvm-19.4.1/model/cvmh1511/include" "--with-cvmh-lib-path=/Users/rajala/ucvm-19.4.1/model/cvmh1511/lib" "--with-gctpc-lib-path=/Users/rajala/ucvm-19.4.1/model/cvmh1511/lib" "--with-cvmh-model-path=/Users/rajala/ucvm-19.4.1/model/cvmh1511/model" "--enable-model-cv" "--with-cv-lib-path=/Users/rajala/ucvm-19.4.1/model/cv/lib" "--with-cv-include-path=/Users/rajala/ucvm-19.4.1/model/cv/include" "--enable-model-iv" "--with-iv-lib-path=/Users/rajala/ucvm-19.4.1/model/iv/lib" "--with-iv-include-path=/Users/rajala/ucvm-19.4.1/model/iv/include" "--prefix=/Users/rajala/ucvm-19.4.1"
make "clean"
make
make "install"
