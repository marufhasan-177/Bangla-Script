%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

extern int yylex(void);
extern FILE *yyin;
void yyerror(char *s)
{
    printf("Input Error: %s\n", s);
    exit(EXIT_FAILURE);
}

typedef enum { INT_TYPE, CHAR_TYPE, FLOAT_TYPE } DataType;

struct symbol {
    char *name;
    DataType type;
    union {
        int ivalue;
        float fvalue;
        char cvalue;
    } value;
};

char ps[1000] = "";

struct symbol symbolTable[100];
int symbolCount = 0;
int findSymbolIndex(char* name);
void addSymbol(char* name, DataType type);
int getSymbolValue(char* name);
float getSymbolFloat(char* name);
char getSymbolChar(char* name);
void upValueInt(char* name, int value);
void upValueFloat(char* name, float value);
void upValueChar(char* name, char value);
%}

%union {
    char* str;   // variable names / strings
    int num;     // int values
    char c;      // char values
    float fnum;
}

%token purno borno dsmk show neo jodi nahole jokhon bar
%token <str> variable seq
%token <str> con
%token <num> iv
%token <fnum> fv
%token <c> ch
%type <num> statement floop
%type <fnum> expression 
%type <str> PRNT

%left PLUS MINUS
%left TIMES DIVIDE MOD
%left AND
%left OR
%left NOT

%%

statements: statements statement
    | statement
    ;

variate: variate ',' variable { addSymbol($3, INT_TYPE); }
        | variable { addSymbol($1, INT_TYPE); }
        | variate ',' variable '=' expression {addSymbol($3, INT_TYPE); upValueInt($3, $5);}
        | variable '=' expression {addSymbol($1, INT_TYPE); upValueInt($1, $3);}
        ;

chariate: chariate ',' variable { addSymbol($3, CHAR_TYPE); }
        | variable { addSymbol($1, CHAR_TYPE); }
        | chariate ',' variable '=' ch {addSymbol($3, CHAR_TYPE); upValueChar($3, $5);}
        | variable '=' ch {addSymbol($1, CHAR_TYPE); upValueChar($1, $3);}
        ;

floatiate: floatiate ',' variable { addSymbol($3, FLOAT_TYPE); }
         | variable { addSymbol($1, FLOAT_TYPE); }
         | floatiate ',' variable '=' fv {addSymbol($3, FLOAT_TYPE); upValueFloat($3, $5);} 
         | variable '=' fv {addSymbol($1, FLOAT_TYPE); upValueFloat($1, $3);}
         ;

PRNT: PRNT ',' variable {
        int idx = findSymbolIndex($3);
        if (symbolTable[idx].type == INT_TYPE) {
            char strn[20];
            sprintf(strn, "%d", symbolTable[idx].value.ivalue);
            strcat(ps, strn);
        } else if (symbolTable[idx].type == CHAR_TYPE) {
            char strn[5];
            sprintf(strn, "%c", symbolTable[idx].value.cvalue);
            strcat(ps, strn);
        } else {
            char strn[30];
            sprintf(strn, "%f", symbolTable[idx].value.fvalue);
            strcat(ps, strn);
        }
        strcpy($$, ps);
    }
    | PRNT ',' seq {
        int l = strlen($3);
        char strn[1000];
        strncpy(strn, $3+1, l-2);  
        strn[l-2] = '\0';
        strcat(ps, strn);
        strcpy($$, ps);
    }
    | PRNT ',' expression {
        char strn[20];
        sprintf(strn, "%f", $3);
        strcat(ps, strn);
        strcpy($$, ps);
    }
    | variable {
        int idx = findSymbolIndex($1);
        if (symbolTable[idx].type == INT_TYPE) {
            char strn[20];
            sprintf(strn, "%d", symbolTable[idx].value.ivalue);
            strcat(ps, strn);
        } else if (symbolTable[idx].type == CHAR_TYPE) {
            char strn[5];
            sprintf(strn, "%c", symbolTable[idx].value.cvalue);
            strcat(ps, strn);
        } else {
            char strn[30];
            sprintf(strn, "%f", symbolTable[idx].value.fvalue);
            strcat(ps, strn);
        }
    } 
    | seq {
        int l = strlen($1);
        char strn[100];
        strncpy(strn, $1+1, l-2);
        strn[l-2] = '\0';
        strcat(ps, strn);}
    | expression {
        char strn[20];
        sprintf(strn, "%d", $1);
        strcat(ps, strn);
    }
    ;

floop: iv bar {$$=$1;}
    |  {$$=1;}

statement: purno variate ';' {}
         | borno chariate ';' {}
         | dsmk floatiate ';' {}
         | show '(' PRNT ')' floop ';' {
            int l = strlen(ps);
            char ps1[100];
            strcpy(ps1, ps);
            if(ps[l-1] == 'n' && ps[l-2] == '\\')
            {
                strncpy(ps1, ps, l-2);
                ps1[l-2]='\0';
            }
            for(int i=0; i<$5; i++)
            {
                printf("%s", ps1);
                if(ps[l-1] == 'n' && ps[l-2] == '\\')
                    printf("\n");
            }
            strcpy(ps, "");
         }
         | variable '=' expression ';' {
            if((int)$3==$3)
                upValueInt($1, $3);
            else
                upValueFloat($1, $3);
         }
         | variable '=' ch ';' {
            upValueChar($1, $3);
         }
         | neo '(' variable ')' ';' {
            int idx = findSymbolIndex($3);
            if (symbolTable[idx].type == INT_TYPE) {
                int a;
                scanf("%d", &a);
                symbolTable[idx].value.ivalue = a;
            }
            else {
                char c;
                scanf(" %c", &c);
                symbolTable[idx].value.cvalue = c;
            }
         }
         | jodi expression con expression show '(' PRNT ')' ';' nahole show '(' PRNT ')' ';' {
            int l = strlen($7), m = strlen($13);
            char ps1[100], ps2[100];
            strcpy(ps1, $7);
            strcpy(ps2, $13);
            if($7[l-1] == 'n' && $7[l-2] == '\\')
            {
                strncpy(ps1, $7, l-2);
                ps1[l-2]='\0';
            }
            if($13[m-1] == 'n' && $13[m-2] == '\\')
            {
                strncpy(ps2, $13+l, m-l-2);
                ps2[m-l-2]='\0';
            }
            
            if (strcmp($3, "gt") == 0) {
                if ($2 > $4) {
                    printf("%s", ps1);
                    if($7[l-1] == 'n' && $7[l-2] == '\\')
                        printf("\n");
                } else {
                    printf("%s", ps2);
                    if($13[m-1] == 'n' && $13[m-2] == '\\')
                        printf("\n");
                }
            }
            else if (strcmp($3, "lt") == 0) {
                if ($2 < $4) {
                    printf("%s", ps1);
                    if($7[l-1] == 'n' && $7[l-2] == '\\')
                        printf("\n");
                } else {
                    printf("%s", ps2);
                    if($13[m-1] == 'n' && $13[m-2] == '\\')
                        printf("\n");
                }
            }
            else if (strcmp($3, "gte") == 0) {
                if ($2 >= $4) {
                    printf("%s", ps1);
                    if($7[l-1] == 'n' && $7[l-2] == '\\')
                        printf("\n");
                } else {
                    printf("%s", ps2);
                    if($13[m-1] == 'n' && $13[m-2] == '\\')
                        printf("\n");
                }
            }
            else if (strcmp($3, "lte") == 0) {
                if ($2 <= $4) {
                    printf("%s", ps1);
                    if($7[l-1] == 'n' && $7[l-2] == '\\')
                        printf("\n");
                } else {
                    printf("%s", ps2);
                    if($13[m-1] == 'n' && $13[m-2] == '\\')
                        printf("\n");
                }
            }
            else if (strcmp($3, "eq") == 0) {
                if ($2 == $4) {
                    printf("%s", ps1);
                    if($7[l-1] == 'n' && $7[l-2] == '\\')
                        printf("\n");
                } else {
                    printf("%s", ps2);
                    if($13[m-1] == 'n' && $13[m-2] == '\\')
                        printf("\n");
                }
            }
            strcpy(ps, "");
         }
         | jokhon expression con expression ':' '[' show '(' variable ')' floop ';' iv ';' ']' {
            int i = $2;
            if(strcmp($3, "gt") == 0)
            {
                while(i>$4)
                {
                    for(int j=0; j<$11; j++)
                        printf("%d", i);
                    i = i - $13;
                    printf("\n");
                }
            }
            else if(strcmp($3, "lt") == 0)
            {
                while(i<$4)
                {
                    for(int j=0; j<$11; j++)
                        printf("%d", i);
                    i = i + $13;
                    printf("\n");
                }
            }
        }
        ;

expression:
    expression PLUS expression  { $$ = $1 + $3; }
    | expression MINUS expression  { $$ = $1 - $3; }
    | expression TIMES expression  { $$ = $1 * $3; }
    | expression DIVIDE expression  {
        if ($3 == 0) {
            yyerror("Division by zero");
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
    }
    | expression MOD expression  {
        if ($3 == 0) {
            yyerror("Division by zero");
            $$ = 0;
        } else {
            $$ = (int)$1 % (int)$3;
        }
    }
    | iv { $$ = $1; }
    | fv { $$ = $1; }
    | variable {
        int idx = findSymbolIndex($1);
        if (symbolTable[idx].type == INT_TYPE)
            $$ = symbolTable[idx].value.ivalue;
        else if (symbolTable[idx].type == FLOAT_TYPE)
            $$ = symbolTable[idx].value.fvalue;
        else
            yyerror("Type mismatch: char cannot be used in int expression");
    }
    | '(' expression ')' { $$ = $2; }
    | expression AND expression { $$ = $1 && $3; }
    | expression OR expression { $$ = $1 || $3; }
    | NOT expression { $$ = !$2; }
    ;
%%

int main()
{
    yyin = fopen("code.txt", "r");
    yyparse();
    fclose(yyin);
    int c;
    while ((c = getchar()) != '\n' && c != EOF);
    printf("\nPress Enter to exit...");
    getchar();
    return 0;
}

int findSymbolIndex(char* name) {
    for (int i = 0; i < symbolCount; i++) {
        if (strcmp(symbolTable[i].name, name) == 0) {
            return i;
        }
    }
    return -1;
}

void addSymbol(char* name, DataType type) {
    int index = findSymbolIndex(name);
    if (index == -1) {
        if (symbolCount < 100) {
            symbolTable[symbolCount].name = strdup(name);
            symbolTable[symbolCount].type = type;
            if (type == INT_TYPE) symbolTable[symbolCount].value.ivalue = 0;
            else symbolTable[symbolCount].value.cvalue = '\0';
            symbolCount++;
        } else {
            printf("Symbol table full!\n");
        }
    } else {
        yyerror("Variable is already declared.\n");
    }
}

int getSymbolValue(char* name) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == INT_TYPE) {
        return symbolTable[index].value.ivalue;
    } else {
        yyerror("Variable isn't declared as int.");
        return 0;
    }
}

float getSymbolFloat(char* name) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == FLOAT_TYPE) {
        return symbolTable[index].value.fvalue;
    } else {
        yyerror("Variable isn't declared as float.");
        return 0.0;
    }
}

char getSymbolChar(char* name) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == CHAR_TYPE) {
        return symbolTable[index].value.cvalue;
    } else {
        yyerror("Variable isn't declared as char.");
        return '\0';
    }
}

void upValueInt(char* name, int value) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == INT_TYPE) {
        symbolTable[index].value.ivalue = value;
    } else {
        yyerror("Variable isn't declared as int.");
    }
}

void upValueFloat(char* name, float value) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == FLOAT_TYPE) {
        symbolTable[index].value.fvalue = value;
    } else {
        yyerror("Variable isn't declared as float.");
    }
}

void upValueChar(char* name, char value) {
    int index = findSymbolIndex(name);
    if (index != -1 && symbolTable[index].type == CHAR_TYPE) {
        symbolTable[index].value.cvalue = value;
    } else {
        yyerror("Variable isn't declared as char.");
    }
}
