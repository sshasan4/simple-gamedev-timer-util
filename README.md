
# simple-gamedev-timer-util
An easily reusable src file that calculates delta time or lets you bench how fast code executes using fully native zig 0.16.0 and zig std library

## How to use
Just drop the time.zig file in your `src/` folder

In the file you want to use it in, copy and paste this at the top.
```
const time = @import("time.zig").Timer;
```

Create a variable of the timer struct.
```rust
pub  fn  main(init:std.process.Init) !void {
	var  timer  =  time.init(init.io, null);
}
```

To use delta time:
```rust
// Game loop
while (){
	timer.update(); // updates delta
	foo(timer.delta_time); // access delta
}
```

To benchmark code:
```rust
timer.start();
foo();
timer.stop("Testing foo"); // outputs "Testing foo: <time>s
```

To use any normal zig Clock methods like get current time:
```rust
timer.clock.now(io);
```
