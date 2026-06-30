# Zoot Compiler

Zoot is a compiler written in Java for the **Zoot programming language**. It performs lexical analysis, syntax analysis, semantic verification, and generates **MIPS assembly code**.

## Features

* Lexical analysis using **JFlex**
* Syntax analysis using **Java CUP**
* Semantic checking and type verification
* Symbol table management
* Support for global and local variables
* Function declarations and calls
* MIPS assembly code generation
* Error reporting for lexical, syntactic, and semantic issues

## Project Structure

```text
zoot/
├── analyse/          # Lexical and syntax analyzers
├── arbre/            # Abstract Syntax Tree (AST)
├── tds/              # Symbol table management
├── exceptions/       # Compiler exception handling
└── ...
```

## Compilation Process

The compiler follows the traditional compilation pipeline:

1. **Lexical Analysis** – Converts source code into tokens.
2. **Syntax Analysis** – Builds an Abstract Syntax Tree (AST).
3. **Semantic Analysis** – Checks declarations, types, and function calls.
4. **Code Generation** – Produces MIPS assembly code.

## Requirements

* Java JDK 8 or later
* JFlex
* Java CUP

## Building the Project

Compile the Java sources:

```bash
javac -d bin src/**/*.java
```

Or build the project using your preferred IDE (IntelliJ IDEA, Eclipse, NetBeans, etc.).

## Usage

Run the compiler with a Zoot source file:

```bash
java -jar zoot.jar program.zoot
```

If the compilation succeeds, the compiler outputs:

```text
COMPILATION OK
```

and generates a corresponding MIPS file:

```text
program.mips
```

## Example

Source file:

```zoot
int x;
x = 5;
print(x);
```

Compile:

```bash
java -jar zoot.jar example.zoot
```

Output:

```text
COMPILATION OK
```

Generated file:

```text
example.mips
```

## Technologies Used

* Java
* JFlex
* Java CUP
* MIPS Assembly

## Educational Purpose

This project was developed as part of a compiler design and programming languages course. Its goal is to demonstrate the implementation of the main phases of a compiler, from lexical analysis to code generation.

## Authors

Developed as an academic compiler project.
