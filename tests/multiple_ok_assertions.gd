@tool extends TestScene

func test():
	Assert.equal(true, true, "should be equal to true")
	Assert.equal(42, 42, "should be equal to 42")
	Assert.equal("hello", "hello", "should be equal to 'hello'")
