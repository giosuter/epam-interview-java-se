% Java SE — OOP Principles
% Author: Giovanni Suter
% Date: \today

# Overview
Encapsulation, Inheritance, Polymorphism, Abstraction.

# Key Questions (Basic → Senior)
- Explain encapsulation with examples.
- LSP and composition-over-inheritance?
- Polymorphism: `Shape s = new Circle()`—dispatch rules.
- Abstraction vs interfaces; default/static methods.

# Code Examples
```java
public interface Engine { void start(); }
public class JetEngine implements Engine { public void start() {} }
public class Airplane {
  private final Engine engine;
  public Airplane(Engine engine) { this.engine = engine; }
  public void takeOff(){ engine.start(); }
}
