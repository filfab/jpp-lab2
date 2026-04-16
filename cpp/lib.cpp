#include <iostream>
#include <stdexcept>

template <unsigned N>
class Ring {
    static_assert(N > 0, "N must be positive");

private:
    unsigned value;

public:
    Ring() : value(0) {}

    Ring(unsigned v) : value(v % N) {}

    explicit operator unsigned() const {
        return value;
    }

    Ring negate() {
        return Ring(N - value);
    }

    Ring& operator=(const Ring& other) = default;

    Ring operator+(const Ring& other) const {
        if (value >= N - other.value) {
            return Ring(value - (N - other.value));
        } else {
            return Ring(value + other.value);
        }
    }

    Ring operator-(const Ring& other) const {
        unsigned rhs = N - other.value;
        if (value >= N - rhs) {
            return Ring(value - (N - rhs));
        } else {
            return Ring(value + rhs);
        }
    }

    Ring operator*(const Ring& other) const {
        unsigned a = value;
        unsigned b = other.value;
        unsigned c = 0;

        while (b > 0) {
            if (b%2 != 0) {
                c = (c + a) % N;
            }
            a = (a * 2) % N;
            b >>= 1;
        }

        return Ring(c);
    }

    static unsigned inverse(unsigned a) {
        long long t = 0, newt = 1;
        long long r = N, newr = a;

        while (newr != 0) {
            long long q = r / newr;

            long long temp = t;
            t = newt;
            newt = temp - q * newt;

            temp = r;
            r = newr;
            newr = temp - q * newr;
        }

        if (r > 1)
            throw std::runtime_error("No inverse");

        if (t < 0)
            t += N;

        return static_cast<unsigned>(t);
    }

    Ring operator/(const Ring& other) const {
        unsigned a = value;
        unsigned b = inverse(other.value);
        unsigned c = 0;

        while (b > 0) {
            if (b%2 != 0) {
                c = (c + a) % N;
            }
            a = (a * 2) % N;
            b >>= 1;
        }

        return Ring(c);
    }

    Ring& operator+=(const Ring& other) {
        if (value >= N - other.value) {
            value -= (N - other.value);
        } else {
            value += other.value;
        }
        return *this;
    }

    Ring& operator-=(const Ring& other) {
        unsigned rhs = N - other.value;
        if (value >= N - rhs) {
            value -= (N - rhs);
        } else {
            value += rhs;
        }
        return *this;
    }

    Ring& operator*=(const Ring& other) {
        unsigned a = value;
        unsigned b = other.value;
        value = 0;

        while (b > 0) {
            if (b%2 != 0) {
                value = (value + a) % N;
            }
            a = (a * 2) % N;
            b >>= 1;
        }

        return *this;
    }

    Ring& operator/=(const Ring& other) {
        unsigned a = value;
        unsigned b = inverse(other.value);
        value = 0;

        while (b > 0) {
            if (b%2 != 0) {
                value = (value + a) % N;
            }
            a = (a * 2) % N;
            b >>= 1;
        }

        return *this;
    }

    bool operator==(const Ring& other) const { return value == other.value; }
    bool operator!=(const Ring& other) const { return value != other.value; }
    bool operator<(const Ring& other) const { return value < other.value; }
    bool operator<=(const Ring& other) const { return value <= other.value; }
    bool operator>(const Ring& other) const { return value > other.value; }
    bool operator>=(const Ring& other) const { return value >= other.value; }

    friend std::ostream& operator<<(std::ostream& os, const Ring& r) {
        return os << r.value;
    }

    friend std::istream& operator>>(std::istream& is, Ring& r) {
        long long v;
        is >> v;
        long long res = v % static_cast<long long>(N);
        if (res < 0) res += N;
        r.value = static_cast<unsigned>(res);
        return is;
    }
};