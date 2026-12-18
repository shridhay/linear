module polynomial;
import std.stdio, std.math, std.conv, std.typecons, std.traits, std.random;
import std.complex : Complex, sqrt, pow;

struct Polynomial(T=double, size_t N=0){

    T[N+1] coeffs = 0;
    Complex!(T)[N] zeros = Complex!(T)(0.0, 0.0);
    ulong degrees = N;
    ulong num_zeros = N;

    this(T[] arr){
        assert(arr.length == N + 1);
        assert(coeffs.length == arr.length);
        for (size_t i = 0; i < N + 1; i++) coeffs[i] = arr[i];
        for (size_t i = 0; i < N; i++) zeros[i] = Complex!(double)(0.0, 0.0);
    }

    this(T[N+1] arr, T[N] vals){
        assert(arr.length == N + 1);
        assert(coeffs.length == arr.length);
        for (size_t i = 0; i < N + 1; i++) coeffs[i] = arr[i];
        for (size_t i = 0; i < N; i++) zeros[i] = Complex!(double)(vals[i], 0.0);
    }

    double eval(T x=0.0){
        return poly(x, coeffs);
    }

    void set_coeffs(T[N] arr){ 
        assert(coeffs.length == arr.length);
        assert(arr.length == N + 1);
        for (size_t i = 0; i < coeffs.length; i++) coeffs[i] = arr[i];
    }

    void set_zeros(Complex!(T)[N] arr){
        assert(zeros.length == arr.length);
        assert(arr.length == N);
        for (size_t i = 0; i < zeros.length; i++) zeros[i] == arr[i];
    }

    T[N+1] get_coeffs(){return coeffs;}

    Complex!(T)[N] get_zeros(){return zeros;}

    ulong get_degrees(){return degrees;}

    string toString(){
        string s = "";
        foreach(i, elem ; coeffs){ 
            s ~= to!string(elem) ~ " x^" ~ to!string(i);
            if(i < N){
                s ~= " + ";
            }
        }
        return s;
    }
} 
