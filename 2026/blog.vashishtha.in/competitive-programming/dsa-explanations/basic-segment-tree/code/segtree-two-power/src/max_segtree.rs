/*
Could use in implementation:
/// This function does not copy, simply verifies security guarentees and recasts Vec as arr.
/// ref: https://doc.rust-lang.org/beta/src/alloc/vec/mod.rs.html#3006-3054
fn convert_into_array<T, const N: usize> (v: Vec<T>) -> [T; N] {
    v.try_into().unwrap_or_else(|v: Vec<T>| panic!("Vec of len {} could not be converted into array length {}", v.len(), N))
}
*/

pub struct SegTree<const N: usize>
where
    [u32; 2*N]: Sized,
{
    buf: [u32; 2*N],
}

impl<const N: usize> SegTree<N>
where
    [u32; 2*N]: Sized,
{
    pub fn new (arr: &[u32; N]) -> Self {
        let mut buf=  [u32::default(); 2*N];
        buf[N..2*N].copy_from_slice(arr);
        for i in (1..N).rev() {
            buf[i] = <u32>::max(buf[2*i], buf[2*i + 1]);
        }

        SegTree {buf}
    }

    pub fn query (&self, (mut l, mut r): (usize, usize)) -> u32 {
        l += N - 1; r += N - 1;
        let mut ans = self.buf[l];
        while l <= r {
            if l % 2 == 1 {
                ans = <u32>::max(ans, self.buf[l]); l += 1;
            }
            if r % 2 == 0 {
                ans = <u32>::max(ans, self.buf[r]); r -= 1;
            }
            l /= 2; r /= 2;
        }
        ans
    }

    pub fn update (&mut self, val: u32, mut idx: usize) {
        idx += N - 1;
        self.buf[idx] = val;
        idx /= 2;

        while idx != 0 {
            self.buf[idx] = <u32>::max(self.buf[2*idx], self.buf[2*idx + 1]);
            idx /= 2;
        }
    }
}

#[cfg(test)]
mod segtree_tests {
    use super::*;

    #[test]
    fn test_segtree () {
        let arr = [4, 3, 2, 8, 5, 1, 2, 1];
        let mut tree = SegTree::new(&arr);
        assert_eq!(tree.query((1, 7)), 8);
        tree.update(9, 2);
        assert_eq!(tree.query((1, 7)), 9);
        assert_eq!(tree.query((1, 3)), 9);
        tree.update(11, 4);
        assert_eq!(tree.query((5, 7)), 5);
    }
}