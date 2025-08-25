// This file tests the RAM32 chip
// Adapted from RAM64.tst to test 32-word RAM
// File: projects/3/b/RAM32.tst

load RAM32.hdl,
compare-to RAM32.cmp,
output-list time%S1.3.1 in%D1.6.1 load%B1.1.1 address%B5.5.1 out%D1.6.1;

// Write 1234 into address 0
set in 1234,
set load 1,
set address 0,
tick,
tock,

// Read from address 0
set load 0,
tick,
tock,
output;

// Write 5678 into address 5
set in 5678,
set load 1,
set address 5,
tick,
tock,

// Read from address 5
set load 0,
tick,
tock,
output;

// Ensure address 0 is still correct
set address 0,
eval,
output;

// Write 9999 to address 31 (last cell)
set in 9999,
set load 1,
set address 31,
tick,
tock,

// Read from address 31
set load 0,
tick,
tock,
output;

// Ensure address 5 still holds its value
set address 5,
eval,
output;

// Try to write with load = 0 (should not store)
set in 8888,
set load 0,
set address 10,
tick,
tock,

// Read from address 10 (should be 0)
eval,
output;

// Write alternating pattern to addresses 16–23
set in %B0101010101010101,
set load 1,
set address 16,
tick,
tock,
set address 17,
tick,
tock,
set address 18,
tick,
tock,
set address 19,
tick,
tock,
set address 20,
tick,
tock,
set address 21,
tick,
tock,
set address 22,
tick,
tock,
set address 23,
tick,
tock,

// Read back values
set load 0,
set address 16,
tick,
tock,
output;
set address 17,
eval,
output;
set address 18,
eval,
output;
set address 19,
eval,
output;
set address 20,
eval,
output;
set address 21,
eval,
output;
set address 22,
eval,
output;
set address 23,
eval,
output;

// Overwrite some values
set load 1,
set in %B1010101010101010,
set address 18,
tick,
tock,
set address 19,
tick,
tock,

// Verify overwrites
set load 0,
set address 18,
tick,
tock,
output;
set address 19,
eval,
output;
set address 16,
eval,
output;
set address 17,
eval,
output;
