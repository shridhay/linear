module FFT;

import std.stdio, std.complex, std.numeric, std.array, std.math, std.mathspecial, std.conv, std.traits, std.algorithm, std.functional;

/* 
Recursively call the dimension below to compute the fft or the ifft.  This goes for both the fft and ifft.
*/

Complex!(T)[] fft1d(T = double)(T[] mat){
    assert(isPowerOf2(mat.length));
    Fft fftObject = new Fft(mat.length);
    return fftObject.fft(mat);
} 

Complex!(T)[] ifft1d(T = double)(Complex!(T)[] mat){
    assert(isPowerOf2(mat.length));
    Fft fftObject = new Fft(mat.length);
    return fftObject.inverseFft(mat);
}

Complex!(T)[][] fft2d(T = double)(T[][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    Fft fftObject = new Fft(cols);
    Complex!(double)[][] res = new Complex!(double)[][](rows, cols);
    T[] list = new T[](rows);
    for(ulong j = 0; j < cols; j++){
        for(ulong i = 0; i < rows; i++){
            list[i] = mat[i][j];
        }
        Complex!(double)[] fftlist = fft1d(list);
        for(ulong i = 0; i < rows; i++){
            res[i][j] = fftlist[i];
        }
    }
    for(ulong i = 0; i < rows; i++){
        res[i] = fftObject.fft(res[i]);
    }
    return res;
}

Complex!(T)[][] ifft2d(T = double)(Complex!(T)[][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    Fft fftObject = new Fft(cols);
    Complex!(double)[][] res = new Complex!(double)[][](rows, cols);
    Complex!(double)[] list = new Complex!(double)[](rows);
    for(ulong j = 0; j < cols; j++){
        for(ulong i = 0; i < rows; i++){
            list[i] = mat[i][j];
        }
        Complex!(double)[] ifftlist = ifft1d(list);
        for(ulong i = 0; i < rows; i++){
            res[i][j] = ifftlist[i];
        }
    }
    for(ulong i = 0; i < rows; i++){
        res[i] = fftObject.inverseFft(res[i]);
    }
    return res;
}

Complex!(T)[][][] fft3d(T = double)(T[][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(blocks));
    Fft fftObject = new Fft(blocks);
    Complex!(double)[][][] res = new Complex!(double)[][][](rows, cols, blocks);
    T[][] rowcol = new T[][](rows, cols);
    for(ulong k = 0; k < blocks; k++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                rowcol[i][j] = mat[i][j][k];
            }
        }
        Complex!(double)[][] fftrowcol = fft2d(rowcol);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                res[i][j][k] = fftrowcol[i][j];
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            res[i][j] = fftObject.fft(res[i][j]);
        }
    }
    return res;
}

Complex!(T)[][][] ifft3d(T = double)(Complex!(T)[][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(blocks));
    Fft fftObject = new Fft(blocks);
    Complex!(double)[][][] res = new Complex!(double)[][][](rows, cols, blocks);
    Complex!(double)[][] rowcol = new Complex!(double)[][](rows, cols);
    for(ulong k = 0; k < blocks; k++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                rowcol[i][j] = mat[i][j][k];
            }
        }
        Complex!(double)[][] ifftrowcol = ifft2d(rowcol);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                res[i][j][k] = ifftrowcol[i][j];
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            res[i][j] = fftObject.inverseFft(res[i][j]);
        }
    }
    return res;
}

Complex!(T)[][][][] fft4d(T = double)(T[][][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    ulong slices = mat[0][0][0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(blocks));
    assert(isPowerOf2(slices));
    Fft fftObject = new Fft(slices);
    Complex!(double)[][][][] res = new Complex!(double)[][][][](rows, cols, blocks, slices);
    T[][][] rowcolblock = new T[][][](rows, cols, blocks);
    for(ulong l = 0; l < slices; l++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    rowcolblock[i][j][k] = mat[i][j][k][l];
                }
            }
        }
        Complex!(double)[][][] fftrowcolblock = fft3d(rowcolblock);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    res[i][j][k][l] = fftrowcolblock[i][j][k];
                }
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            for(ulong k = 0; k < blocks; k++){
                res[i][j][k] = fftObject.fft(res[i][j][k]);
            }
        }
    }
    return res;
}

Complex!(T)[][][][] ifft4d(T = double)(Complex!(T)[][][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    ulong slices = mat[0][0][0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(blocks));
    assert(isPowerOf2(slices));
    Fft fftObject = new Fft(slices);
    Complex!(double)[][][][] res = new Complex!(double)[][][][](rows, cols, blocks, slices);
    Complex!(double)[][][] rowcolblock = new Complex!(double)[][][](rows, cols, blocks);
    for(ulong l = 0; l < slices; l++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    rowcolblock[i][j][k] = mat[i][j][k][l];
                }
            }
        }
        Complex!(double)[][][] ifftrowcolblock = ifft3d(rowcolblock);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    res[i][j][k][l] = ifftrowcolblock[i][j][k];
                }
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            for(ulong k = 0; k < blocks; k++){
                res[i][j][k] = fftObject.inverseFft(res[i][j][k]);
            }
        }
    }
    return res;
}

Complex!(T)[][][][][] fft5d(T = double)(T[][][][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    ulong slices = mat[0][0][0].length;
    ulong bands = mat[0][0][0][0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(slices));
    assert(isPowerOf2(blocks));
    assert(isPowerOf2(bands));
    Fft fftObject = new Fft(bands);
    Complex!(double)[][][][][] res = new Complex!(double)[][][][][](rows, cols, blocks, slices, bands);
    T[][][][] rowcolblockslice = new T[][][][](rows, cols, blocks, slices);
    for(ulong m = 0; m < bands; m++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    for(ulong l = 0; l < slices; l++){
                        rowcolblockslice[i][j][k][l] = mat[i][j][k][l][m];
                    }
                }
            }
        }
        Complex!(double)[][][][] fftrowcolblockslice = fft4d(rowcolblockslice);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    for(ulong l = 0; l < slices; l++){
                        res[i][j][k][l][m] = fftrowcolblockslice[i][j][k][l];
                    }
                }
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            for(ulong k = 0; k < blocks; k++){
                for(ulong l = 0; l < slices; l++){
                    res[i][j][k][l] = fftObject.fft(res[i][j][k][l]);
                }
            }
        }
    }
    return res;
}

Complex!(T)[][][][][] ifft5d(T = double)(Complex!(T)[][][][][] mat){
    ulong rows = mat.length;
    ulong cols = mat[0].length;
    ulong blocks = mat[0][0].length; 
    ulong slices = mat[0][0][0].length;
    ulong bands = mat[0][0][0][0].length;
    assert(isPowerOf2(rows));
    assert(isPowerOf2(cols));
    assert(isPowerOf2(slices));
    assert(isPowerOf2(blocks));
    assert(isPowerOf2(bands));
    Fft fftObject = new Fft(bands);
    Complex!(double)[][][][][] res = new Complex!(double)[][][][][](rows, cols, blocks, slices, bands);
    Complex!(double)[][][][] rowcolblockslice = new Complex!(double)[][][][](rows, cols, blocks, slices);
    for(ulong m = 0; m < bands; m++){
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    for(ulong l = 0; l < slices; l++){
                        rowcolblockslice[i][j][k][l] = mat[i][j][k][l][m];
                    }
                }
            }
        }
        Complex!(double)[][][][] fftrowcolblockslice = ifft4d(rowcolblockslice);
        for(ulong i = 0; i < rows; i++){
            for(ulong j = 0; j < cols; j++){
                for(ulong k = 0; k < blocks; k++){
                    for(ulong l = 0; l < slices; l++){
                        res[i][j][k][l][m] = fftrowcolblockslice[i][j][k][l];
                    }
                }
            }
        }
    }
    for(ulong i = 0; i < rows; i++){
        for(ulong j = 0; j < cols; j++){
            for(ulong k = 0; k < blocks; k++){
                for(ulong l = 0; l < slices; l++){
                    res[i][j][k][l] = fftObject.inverseFft(res[i][j][k][l]);
                }
            }
        }
    }
    return res;
}
