%{
#include "parse.tab.h"
#include<string.h>
%}

%%
purno                  {return purno;}
borno                  {return borno;}
dsmk                   { return dsmk; }
dekhao                 {return show;}
neo                    {return neo;}
jodi                   {return jodi;}
nahole                 {return nahole;}
jokhon                 {return jokhon;}
bar                    {return bar;}
and                    {return AND;}
or                     {return OR;}
not                    {return NOT;}
"+"                    {return PLUS;}
"-"                    {return MINUS;}
"*"                    {return TIMES;}
"/"                    {return DIVIDE;}
"%"                    {return MOD;}
gt|lt|gte|lte|eq       {yylval.str = strdup(yytext); return con;}
[a-zA-Z_][a-zA-Z0-9_]* {yylval.str=strdup(yytext); return variable;}
[0-9]+                 {yylval.num=atoi(yytext); return iv;}
[0-9]+\.[0-9]+        { yylval.fnum = atof(yytext); return fv; }
\'.\'                  { yylval.c = yytext[1]; return ch; }
\"[^\"]+\"             { yylval.str = strdup(yytext); return seq; }
[ \t\n]+    {}
.   {return yytext[0];}
%%

int yywrap(void)
{
    return 1;
}