import FakedMacro

let a = 17
let b = 25

@Faked
protocol Parent {
  var x: Int { get }
}

@Faked(inherit: ["EmptyParent"])
protocol Child: Parent {
  @FakeDefault(2) var y: Int { get }
  @FakeDefault(exp: "x") func f(x: Int) -> Int
}
