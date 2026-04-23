# The Bangla-script - Bengali Programming Language

A simple, educational programming language with Bengali keywords, designed to make programming accessible to Bengali speakers.

#developers 
       name               id
1. Md Maruf hasan     [241-15-177]
2. Nabil Nowsad Khan  [241-15-792]
3. Sajidur Rahman     [232-15-889]
4. Tanvir Hasan Nahid [232-15-560]


## 📋 Features

- Variable declarations (purno, borno, dsmk)
- Input/Output operations (`neo`, `dekhao`)
- Arithmetic operations (+, -, *, /, %)
- Conditional statements (`jodi`, `nahole`)
- While loops (`jokhon`)
- Comparison operators (gt, lt, gte, lte, eq)
- Logical operators (AND, OR, NOT)

## 🚀 Getting Started

### Prerequisites
- GCC compiler
- Flex (lexical analyzer)
- Bison (parser generator)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/shohoj-lang.git
cd shohoj-lang

# Generate lexer and parser
flex editor.l
bison -d parse.y

# Compile
gcc lex.yy.c parse.tab.c -o a -lm

# Run
./a


