---@meta

---@class luassert.stub.oncall
local stub_oncall = {}

---Set values to return when the stub is called with the matching arguments.
---@param ... any Values to return
---@return luassert.stub stub The stub, for chaining
function stub_oncall.returns(...) end

---Set a function to invoke when the stub is called with the matching arguments.
---@param func function The function to invoke
---@return luassert.stub stub The stub, for chaining
function stub_oncall.invokes(func) end

---@class luassert.stub.by_default
local stub_by_default = {}

---Set the default values to return when the stub is called.
---@param ... any Values to return
---@return luassert.stub stub The stub, for chaining
function stub_by_default.returns(...) end

---Set the default function to invoke when the stub is called.
---@param func function The function to invoke
---@return luassert.stub stub The stub, for chaining
function stub_by_default.invokes(func) end

---Function similarly to spies, except that stubs do not call the function that they replace.
---@class luassert.stub : luassert.spy
local stub_instance = {}

---Set the default values to return when the stub is called.
---@param ... any Values to return
---@return luassert.stub stub The stub, for chaining
function stub_instance:returns(...) end

---Set the default function to invoke when the stub is called.
---@param func function The function to invoke
---@return luassert.stub stub The stub, for chaining
function stub_instance:invokes(func) end

---Set argument-specific return values or callbacks. Returns an object on which
---you call `.returns(...)` or `.invokes(func)` to configure what happens when
---the stub is called with those specific arguments.
---@param ... any The arguments to match on
---@return luassert.stub.oncall
function stub_instance:on_call_with(...) end

---Default return values and callback, used when no `on_call_with` condition matches.
---@type luassert.stub.by_default
stub_instance.by_default = stub_by_default

---A stub factory that creates stubs replacing methods in a table.
---@class luassert.stub.factory
---@overload fun(object:table, key:string, ...:any):luassert.stub
local stub_factory = {}

---Creates a new stub that replaces a method in a table in place.
---@param object table The object that the method is in
---@param key string The key of the method in `object` to replace
---@param ... any A function that operates on the remaining passed-in values and returns more values, or just values to return
---@return luassert.stub stub A stub object that can be used to perform assertions
---
---## Example
---```
---describe("Stubs", function()
---    local t = {
---        lottery = function(...)
---            print("Your numbers: " .. table.concat({ ... }, ","))
---        end,
---    }
---
---    it("Tests stubs", function()
---        local myStub = stub.new(t, "lottery")
---
---        t.lottery(1, 2, 3) -- does not print
---        t.lottery(4, 5, 6) -- does not print
---
---        assert.stub(myStub).called_with(1, 2, 3)
---        assert.stub(myStub).called_with(4, 5, 6)
---        assert.stub(myStub).called(2)
---        assert.stub(myStub).called_less_than(3)
---
---        myStub:revert()
---
---        t.lottery(10, 11, 12) -- prints
---    end)
---end)
---```
function stub_factory.new(object, key, ...) end

return stub_factory
