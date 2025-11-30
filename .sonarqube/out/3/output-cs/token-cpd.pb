Ï
q/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Validations/UpdateCustomerCommandValidation.cs
	namespace 	
DDD
 
. 
Domain 
. 
Validations  
;  !
public 
class +
UpdateCustomerCommandValidation ,
:- .
CustomerValidation/ A
<A B!
UpdateCustomerCommandB W
>W X
{ 
public 
+
UpdateCustomerCommandValidation *
(* +
)+ ,
{ 

ValidateId		 
(		 
)		 
;		 
ValidateName

 
(

 
)

 
;

 
ValidateBirthDate 
( 
) 
; 
ValidateEmail 
( 
) 
; 
} 
} ë
q/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Validations/RemoveCustomerCommandValidation.cs
	namespace 	
DDD
 
. 
Domain 
. 
Validations  
;  !
public 
class +
RemoveCustomerCommandValidation ,
:- .
CustomerValidation/ A
<A B!
RemoveCustomerCommandB W
>W X
{ 
public 
+
RemoveCustomerCommandValidation *
(* +
)+ ,
{ 

ValidateId		 
(		 
)		 
;		 
}

 
} ª
v/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Validations/RegisterNewCustomerCommandValidation.cs
	namespace 	
DDD
 
. 
Domain 
. 
Validations  
;  !
public 
class 0
$RegisterNewCustomerCommandValidation 1
:2 3
CustomerValidation4 F
<F G&
RegisterNewCustomerCommandG a
>a b
{ 
public 
0
$RegisterNewCustomerCommandValidation /
(/ 0
)0 1
{ 
ValidateName		 
(		 
)		 
;		 
ValidateBirthDate

 
(

 
)

 
;

 
ValidateEmail 
( 
) 
; 
} 
} ˝
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Validations/CustomerValidation.cs
	namespace 	
DDD
 
. 
Domain 
. 
Validations  
;  !
public		 
abstract		 
class		 
CustomerValidation		 (
<		( )
T		) *
>		* +
:		, -
AbstractValidator		. ?
<		? @
T		@ A
>		A B
where

 	
T


 
:

 
CustomerCommand

 
{ 
	protected 
static 
bool 
HaveMinimumAge (
(( )
DateTime) 1
	birthDate2 ;
); <
{ 
return 
	birthDate 
<= 
DateTime $
.$ %
Now% (
.( )
AddYears) 1
(1 2
-2 3
$num3 5
)5 6
;6 7
} 
	protected 
void 
ValidateName 
(  
)  !
{ 
RuleFor 
( 
c 
=> 
c 
. 
Name 
) 
. 
NotEmpty 
( 
) 
. 
WithMessage #
(# $
$str$ M
)M N
. 
Length 
( 
$num 
, 
$num 
) 
. 
WithMessage '
(' (
$str( Y
)Y Z
;Z [
} 
	protected 
void 
ValidateBirthDate $
($ %
)% &
{ 
RuleFor 
( 
c 
=> 
c 
. 
	BirthDate  
)  !
. 
NotEmpty 
( 
) 
. 
Must 
( 
HaveMinimumAge  
)  !
. 
WithMessage 
( 
$str B
)B C
;C D
} 
	protected   
void   
ValidateEmail    
(    !
)  ! "
{!! 
RuleFor"" 
("" 
c"" 
=>"" 
c"" 
."" 
Email"" 
)"" 
.## 
NotEmpty## 
(## 
)## 
.$$ 
EmailAddress$$ 
($$ 
)$$ 
;$$ 
}%% 
	protected'' 
void'' 

ValidateId'' 
('' 
)'' 
{(( 
RuleFor)) 
()) 
c)) 
=>)) 
c)) 
.)) 
Id)) 
))) 
.** 
NotEqual** 
(** 
Guid** 
.** 
Empty**  
)**  !
;**! "
}++ 
},, ë
y/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Specifications/CustomerFilterPaginatedSpecification.cs
	namespace 	
DDD
 
. 
Domain 
. 
Specifications #
;# $
public 
class 0
$CustomerFilterPaginatedSpecification 1
:2 3
BaseSpecification4 E
<E F
CustomerF N
>N O
{ 
public 
0
$CustomerFilterPaginatedSpecification /
(/ 0
int0 3
skip4 8
,8 9
int: =
take> B
)B C
: 	
base
 
( 
i 
=> 
true 
) 
{		 
ApplyPaging

 
(

 
skip

 
,

 
take

 
)

 
;

  
} 
} ˚.
f/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Specifications/BaseSpecification.cs
	namespace 	
DDD
 
. 
Domain 
. 
Specifications #
;# $
public		 
abstract		 
class		 
BaseSpecification		 '
<		' (
T		( )
>		) *
:		+ ,
ISpecification		- ;
<		; <
T		< =
>		= >
{

 
	protected 
BaseSpecification 
(  

Expression  *
<* +
Func+ /
</ 0
T0 1
,1 2
bool3 7
>7 8
>8 9
criteria: B
)B C
{ 
Criteria 
= 
criteria 
; 
} 
public 


Expression 
< 
Func 
< 
T 
, 
bool "
>" #
># $
Criteria% -
{. /
get0 3
;3 4
}5 6
public 

List 
< 

Expression 
< 
Func 
<  
T  !
,! "
object# )
>) *
>* +
>+ ,
Includes- 5
{6 7
get8 ;
;; <
}= >
=? @
newA D
ListE I
<I J

ExpressionJ T
<T U
FuncU Y
<Y Z
TZ [
,[ \
object] c
>c d
>d e
>e f
(f g
)g h
;h i
public 

List 
< 
string 
> 
IncludeStrings &
{' (
get) ,
;, -
}. /
=0 1
new2 5
List6 :
<: ;
string; A
>A B
(B C
)C D
;D E
public 


Expression 
< 
Func 
< 
T 
, 
object $
>$ %
>% &
OrderBy' .
{/ 0
get1 4
;4 5
private6 =
set> A
;A B
}C D
public 


Expression 
< 
Func 
< 
T 
, 
object $
>$ %
>% &
OrderByDescending' 8
{9 :
get; >
;> ?
private@ G
setH K
;K L
}M N
public 


Expression 
< 
Func 
< 
T 
, 
object $
>$ %
>% &
GroupBy' .
{/ 0
get1 4
;4 5
private6 =
set> A
;A B
}C D
public 

int 
Take 
{ 
get 
; 
private "
set# &
;& '
}( )
public 

int 
Skip 
{ 
get 
; 
private "
set# &
;& '
}( )
public   

bool   
IsPagingEnabled   
{    !
get  " %
;  % &
private  ' .
set  / 2
;  2 3
}  4 5
=  6 7
false  8 =
;  = >
	protected"" 
virtual"" 
void"" 

AddInclude"" %
(""% &

Expression""& 0
<""0 1
Func""1 5
<""5 6
T""6 7
,""7 8
object""9 ?
>""? @
>""@ A
includeExpression""B S
)""S T
{## 
Includes$$ 
.$$ 
Add$$ 
($$ 
includeExpression$$ &
)$$& '
;$$' (
}%% 
	protected'' 
virtual'' 
void'' 

AddInclude'' %
(''% &
string''& ,
includeString''- :
)'': ;
{(( 
IncludeStrings)) 
.)) 
Add)) 
()) 
includeString)) (
)))( )
;))) *
}** 
	protected,, 
virtual,, 
void,, 
ApplyPaging,, &
(,,& '
int,,' *
skip,,+ /
,,,/ 0
int,,1 4
take,,5 9
),,9 :
{-- 
Skip.. 
=.. 
skip.. 
;.. 
Take// 
=// 
take// 
;// 
IsPagingEnabled00 
=00 
true00 
;00 
}11 
	protected33 
virtual33 
void33 
ApplyOrderBy33 '
(33' (

Expression33( 2
<332 3
Func333 7
<337 8
T338 9
,339 :
object33; A
>33A B
>33B C
orderByExpression33D U
)33U V
{44 
OrderBy55 
=55 
orderByExpression55 #
;55# $
}66 
	protected88 
virtual88 
void88 "
ApplyOrderByDescending88 1
(881 2

Expression882 <
<88< =
Func88= A
<88A B
T88B C
,88C D
object88E K
>88K L
>88L M'
orderByDescendingExpression88N i
)88i j
{99 
OrderByDescending:: 
=:: '
orderByDescendingExpression:: 7
;::7 8
};; 
	protected>> 
virtual>> 
void>> 
ApplyGroupBy>> '
(>>' (

Expression>>( 2
<>>2 3
Func>>3 7
<>>7 8
T>>8 9
,>>9 :
object>>; A
>>>A B
>>>B C
groupByExpression>>D U
)>>U V
{?? 
GroupBy@@ 
=@@ 
groupByExpression@@ #
;@@# $
}AA 
}BB ˇ
h/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Webhooks/WebhookProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Webhooks '
;' (
public		 
class		 
WebhookProvider		 
:		 
IWebhookProvider		 /
{

 
private 
readonly 
IConfiguration #
_configuration$ 2
;2 3
public 

WebhookProvider 
( 
IConfiguration )
configuration* 7
)7 8
{ 
_configuration 
= 
configuration &
;& '
} 
public 

async 
Task 
Send 
( 
string !
message" )
)) *
{ 
var 
client 
= 
new 

HttpClient #
(# $
)$ %
;% &
var 
uri 
= 
_configuration  
.  !
GetValue! )
<) *
string* 0
>0 1
(1 2
$str2 A
)A B
;B C
if 

( 
string 
. 
IsNullOrEmpty  
(  !
uri! $
)$ %
)% &
{ 	
return 
; 
} 	
await 
client 
. 
PostAsJsonAsync $
($ %
uri% (
,( )
new* -
{. /
text0 4
=5 6
message7 >
}? @
)@ A
;A B
} 
} È
i/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Webhooks/IWebhookProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Webhooks '
;' (
public 
	interface 
IWebhookProvider !
{ 
Task 
Send	 
( 
string 
message 
) 
; 
} µ
e/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Office/OfficeProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Office %
;% &
public 
class 
OfficeProvider 
: 
IOfficeProvider -
{ 
private 
readonly  
IOfficeInfraProvider ) 
_officeInfraProvider* >
;> ?
public

 

OfficeProvider

 
(

  
IOfficeInfraProvider

 .
officeInfraProvider

/ B
)

B C
{  
_officeInfraProvider 
= 
officeInfraProvider 2
;2 3
} 
public 

string  
ExportAndUploadExcel &
<& '
T' (
>( )
() *
IList* /
</ 0
T0 1
>1 2
data3 7
,7 8
IList9 >
<> ?
ExcelFormat? J
>J K
formatsL S
,S T
stringU [
fileName\ d
)d e
{ 
var 
dt 
=  
_officeInfraProvider %
.% &
ToDataTable& 1
<1 2
T2 3
>3 4
(4 5
data5 9
)9 :
;: ;
var 
dataSet 
= 
new 
DataSet !
(! "
)" #
;# $
dataSet 
. 
Tables 
. 
Add 
( 
dt 
) 
; 
return  
_officeInfraProvider #
.# $
ExportExcel$ /
(/ 0
dataSet0 7
,7 8
formats9 @
,@ A
fileNameB J
)J K
;K L
} 
} Ú
f/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Office/IOfficeProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Office %
;% &
public 
	interface 
IOfficeProvider  
{ 
string 
 
ExportAndUploadExcel 
<  
T  !
>! "
(" #
IList# (
<( )
T) *
>* +
data, 0
,0 1
IList2 7
<7 8
ExcelFormat8 C
>C D
formatsE L
,L M
stringN T
fileNameU ]
)] ^
;^ _
} §
b/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Office/ExcelFormat.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Office %
;% &
public 
class 
ExcelFormat 
{ 
public 

string 
ColId 
{ 
get 
; 
set "
;" #
}$ %
public 

string 
ColName 
{ 
get 
;  
set! $
;$ %
}& '
public		 

int		 
ColIndex		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
public 

int 
Width 
{ 
get 
; 
set 
;  
}! "
public 

bool 
IsBold 
{ 
get 
; 
set !
;! "
}# $
public 

bool 

IsCurrency 
{ 
get  
;  !
set" %
;% &
}' (
public 

bool 
IsDate 
{ 
get 
; 
set !
;! "
}# $
public 

bool 
IsHide 
{ 
get 
; 
set !
;! "
}# $
} ™
a/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Mail/MailProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Mail #
;# $
public

 
class

 
MailProvider

 
:

 
IMailProvider

 )
{ 
public 

MailProvider 
( 
)X Y
{ 
} 
public 

Task 
Send 
( 
MailMessage  
message! (
)( )
{ 
throw 
new 
System 
. #
NotImplementedException 0
(0 1
)1 2
;2 3
} 
}88 ≥
`/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Mail/MailMessage.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Mail #
;# $
public 
class 
MailMessage 
{ 
public 

MailAddress 
From 
{ 
get !
;! "
set# &
;& '
}( )
public		 

List		 
<		 
MailAddress		 
>		 
To		 
{		  !
get		" %
;		% &
set		' *
;		* +
}		, -
public 

List 
< 
MailAddress 
> 
Cc 
{  !
get" %
;% &
set' *
;* +
}, -
public 

List 
< 
MailAddress 
> 
Bcc  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

List 
< 
MailAttachment 
> 
Attachments  +
{, -
get. 1
;1 2
set3 6
;6 7
}8 9
public 

string 
Subject 
{ 
get 
;  
set! $
;$ %
}& '
public 

string 
PlainTextContent "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 

string 

TemplateId 
{ 
get "
;" #
set$ '
;' (
}) *
public 

object 
DynamicTemplateData %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
} ó
c/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Mail/MailAttachment.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Mail #
;# $
public 
class 
MailAttachment 
{ 
public 

string 
FileName 
{ 
get  
;  !
set" %
;% &
}' (
public 

string 
MimeType 
{ 
get  
;  !
set" %
;% &
}' (
} ä
`/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Mail/MailAddress.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Mail #
;# $
public 
class 
MailAddress 
{ 
public 

string 
Email 
{ 
get 
; 
set "
;" #
}$ %
public 

string 
Name 
{ 
get 
; 
set !
;! "
}# $
} ‡
b/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Mail/IMailProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Mail #
;# $
public 
	interface 
IMailProvider 
{ 
Task 
Send	 
( 
MailMessage 
message !
)! "
;" #
} ÷
v/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/Notification/NotificationProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
class  
NotificationProvider !
:" #!
INotificationProvider$ 9
{ 
private		 
readonly		 
IHubContext		  
<		  !
NotificationHub		! 0
,		0 1
INotificationHub		2 B
>		B C
_hubContext		D O
;		O P
public 
 
NotificationProvider 
(  
IHubContext  +
<+ ,
NotificationHub, ;
,; <
INotificationHub= M
>M N

hubContextO Y
)Y Z
{ 
_hubContext 
= 

hubContext  
;  !
} 
public 

async 
Task 
	JoinGroup 
(  
string  &
	groupName' 0
)0 1
{ 
var 
connectionId 
= 
string !
.! "
Empty" '
;' (
await 
_hubContext 
. 
Groups  
.  !
AddToGroupAsync! 0
(0 1
connectionId1 =
,= >
	groupName? H
)H I
;I J
await 
_hubContext 
. 
Clients !
.! "
Group" '
(' (
	groupName( 1
)1 2
.2 3
	JoinGroup3 <
(< =
	groupName= F
)F G
;G H
} 
public 

async 
Task 

LeaveGroup  
(  !
string! '
	groupName( 1
)1 2
{ 
var 
connectionId 
= 
string !
.! "
Empty" '
;' (
await   
_hubContext   
.   
Clients   !
.  ! "
Group  " '
(  ' (
	groupName  ( 1
)  1 2
.  2 3

LeaveGroup  3 =
(  = >
	groupName  > G
)  G H
;  H I
await!! 
_hubContext!! 
.!! 
Groups!!  
.!!  ! 
RemoveFromGroupAsync!!! 5
(!!5 6
connectionId!!6 B
,!!B C
	groupName!!D M
)!!M N
;!!N O
}"" 
public$$ 

async$$ 
Task$$ 
Send$$ 
($$ 
NotificationItem$$ +
item$$, 0
)$$0 1
{%% 
var&& 
	groupName&& 
=&& 
$"&& 
{&& 
nameof&& !
(&&! "
NotificationItem&&" 2
.&&2 3
UserId&&3 9
)&&9 :
}&&: ;
$str&&; <
{&&< =
item&&= A
.&&A B
UserId&&B H
}&&H I
"&&I J
;&&J K
await'' 
_hubContext'' 
.'' 
Clients'' !
.''! "
Group''" '
(''' (
	groupName''( 1
)''1 2
.''2 3
Send''3 7
(''7 8
item''8 <
)''< =
;''= >
}(( 
})) æ
r/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/Notification/NotificationItem.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
class 
NotificationItem 
{ 
public 

bool 
Status 
{ 
get 
; 
set !
;! "
}# $
=% &
true' +
;+ ,
public 

string 
Message 
{ 
get 
;  
set! $
;$ %
}& '
=( )
string* 0
.0 1
Empty1 6
;6 7
public		 

int		 
UserId		 
{		 
get		 
;		 
set		  
;		  !
}		" #
}

 ∏
q/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/Notification/NotificationHub.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
class 
NotificationHub 
: 
Hub "
<" #
INotificationHub# 3
>3 4
{ 
public		 

Task		 
Send		 
(		 
NotificationItem		 %
item		& *
)		* +
{

 
var 
	groupName 
= 
$" 
{ 
nameof !
(! "
NotificationItem" 2
.2 3
UserId3 9
)9 :
}: ;
$str; <
{< =
item= A
.A B
UserIdB H
}H I
"I J
;J K
return 
Clients 
. 
Group 
( 
	groupName &
)& '
.' (
Send( ,
(, -
item- 1
)1 2
;2 3
} 
public 

async 
Task 
	JoinGroup 
(  
string  &
	groupName' 0
)0 1
{ 
await 
Groups 
. 
AddToGroupAsync $
($ %
Context% ,
., -
ConnectionId- 9
,9 :
	groupName; D
)D E
;E F
await 
Clients 
. 
Group 
( 
	groupName %
)% &
.& '
	JoinGroup' 0
(0 1
	groupName1 :
): ;
;; <
} 
public 

async 
Task 

LeaveGroup  
(  !
string! '
	groupName( 1
)1 2
{ 
await 
Clients 
. 
Group 
( 
	groupName %
)% &
.& '

LeaveGroup' 1
(1 2
	groupName2 ;
); <
;< =
await 
Groups 
.  
RemoveFromGroupAsync )
() *
Context* 1
.1 2
ConnectionId2 >
,> ?
	groupName@ I
)I J
;J K
} 
} Ç
w/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/Notification/INotificationProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
	interface !
INotificationProvider &
{ 
Task 
Send	 
( 
NotificationItem 
item #
)# $
;$ %
Task		 
	JoinGroup			 
(		 
string		 
	groupName		 #
)		# $
;		$ %
Task 

LeaveGroup	 
( 
string 
	groupName $
)$ %
;% &
} ¯
r/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/Notification/INotificationHub.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
	interface 
INotificationHub !
{ 
Task 
Send	 
( 
NotificationItem 
item #
)# $
;$ %
Task		 
	JoinGroup			 
(		 
string		 
	groupName		 #
)		# $
;		$ %
Task 

LeaveGroup	 
( 
string 
	groupName $
)$ %
;% &
} Ö
^/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hubs/HubRoutes.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hubs #
;# $
public 
static 
class 
	HubRoutes 
{ 
public 

static 
readonly 
string !
Notification" .
=/ 0
$str1 @
;@ A
} €
]/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Http/Response.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Http #
;# $
public 
class 
Response 
{ 
public 

string 
Version 
{ 
get 
;  
set! $
;$ %
}& '
public 

int 

StatusCode 
{ 
get 
;  
set! $
;$ %
}& '
public		 

string		 
	RequestId		 
{		 
get		 !
;		! "
set		# &
;		& '
}		( )
public 

string 
Message 
{ 
get 
;  
set! $
;$ %
}& '
public 

object 
Result 
{ 
get 
; 
set  #
;# $
}% &
} €
b/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Http/IHttpProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Http #
;# $
public 
	interface 
IHttpProvider 
{		 
Task

 
<

 	
T

	 

>


 
GetAsync

 
<

 
T

 
>

 
(

 

HttpClient

 "

httpClient

# -
,

- .
string

/ 5
url

6 9
,

9 :

Dictionary

; E
<

E F
string

F L
,

L M
string

N T
>

T U
queryParams

V a
=

b c
null

d h
,

h i

Dictionary

j t
<

t u
string

u {
,

{ |
string	

} É
>


É Ñ
headers


Ö å
=


ç é
null


è ì
)


ì î
;


î ï
Task 
< 	
T	 

>
 
PostAsJsonAsync 
< 
T 
> 
( 

HttpClient )

httpClient* 4
,4 5
string6 <
url= @
,@ A
objectB H
dataI M
,M N

DictionaryO Y
<Y Z
stringZ `
,` a
stringb h
>h i
queryParamsj u
=v w
nullx |
,| }

Dictionary	~ à
<
à â
string
â è
,
è ê
string
ë ó
>
ó ò
headers
ô †
=
° ¢
null
£ ß
)
ß ®
;
® ©
Task 
< 	
T	 

>
 %
PostAsFormUrlEncodedAsync %
<% &
T& '
>' (
(( )

HttpClient) 3

httpClient4 >
,> ?
string@ F
urlG J
,J K

DictionaryL V
<V W
stringW ]
,] ^
string_ e
>e f
datag k
,k l

Dictionarym w
<w x
stringx ~
,~ 
string
Ä Ü
>
Ü á
queryParams
à ì
=
î ï
null
ñ ö
,
ö õ

Dictionary
ú ¶
<
¶ ß
string
ß ≠
,
≠ Æ
string
Ø µ
>
µ ∂
headers
∑ æ
=
ø ¿
null
¡ ≈
)
≈ ∆
;
∆ «
Task 
< 	
Stream	 
> 
GetStreamAsync 
(  

HttpClient  *

httpClient+ 5
,5 6
string7 =
url> A
,A B

DictionaryC M
<M N
stringN T
,T U
stringV \
>\ ]
queryParams^ i
=j k
nulll p
,p q

Dictionaryr |
<| }
string	} É
,
É Ñ
string
Ö ã
>
ã å
headers
ç î
=
ï ñ
null
ó õ
)
õ ú
;
ú ù
} ø
_/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Http/IFooClient.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Http #
;# $
public 
	interface 

IFooClient 
{ 
[		 
Get		 
(		 	
$str			 
)		 
]		 
Task

 
<

 	
object

	 
>

 
GetAll

 
(

 
)

 
;

 
} Ïj
a/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Http/HttpProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Http #
;# $
public

 
class

 
HttpProvider

 
:

 
IHttpProvider

 )
{ 
public 

async 
Task 
< 
T 
> 
GetAsync !
<! "
T" #
># $
($ %

HttpClient% /

httpClient0 :
,: ;
string< B
urlC F
,F G

DictionaryH R
<R S
stringS Y
,Y Z
string[ a
>a b
queryParamsc n
=o p
nullq u
,u v

Dictionary	w Å
<
Å Ç
string
Ç à
,
à â
string
ä ê
>
ê ë
headers
í ô
=
ö õ
null
ú †
)
† °
{ 
try 
{ 	
var 
request 
= 
CreateGetRequest *
(* +
url+ .
,. /
queryParams0 ;
,; <
headers= D
)D E
;E F
var 
response 
= 
await  

httpClient! +
.+ ,
	SendAsync, 5
(5 6
request6 =
)= >
;> ?
if 
( 
response 
. 
IsSuccessStatusCode ,
), -
{ 
return 
await 
ReadAsAsync (
<( )
T) *
>* +
(+ ,
response, 4
)4 5
;5 6
} 
return 
default 
; 
} 	
catch 
( 
	Exception 
ex 
) 
{ 	
Console 
. 
	WriteLine 
( 
ex  
.  !
Message! (
)( )
;) *
throw 
; 
} 	
} 
public   

async   
Task   
<   
Stream   
>   
GetStreamAsync   ,
(  , -

HttpClient  - 7

httpClient  8 B
,  B C
string  D J
url  K N
,  N O

Dictionary  P Z
<  Z [
string  [ a
,  a b
string  c i
>  i j
queryParams  k v
=  w x
null  y }
,  } ~

Dictionary	   â
<
  â ä
string
  ä ê
,
  ê ë
string
  í ò
>
  ò ô
headers
  ö °
=
  ¢ £
null
  § ®
)
  ® ©
{!! 
try"" 
{## 	
return%% 
await%% 

httpClient%% #
.%%# $
GetStreamAsync%%$ 2
(%%2 3
url%%3 6
)%%6 7
;%%7 8
}&& 	
catch'' 
('' 
	Exception'' 
ex'' 
)'' 
{(( 	
Console)) 
.)) 
	WriteLine)) 
()) 
ex))  
.))  !
Message))! (
)))( )
;))) *
throw** 
;** 
}++ 	
},, 
public.. 

async.. 
Task.. 
<.. 
T.. 
>.. 
PostAsJsonAsync.. (
<..( )
T..) *
>..* +
(..+ ,

HttpClient.., 6

httpClient..7 A
,..A B
string..C I
url..J M
,..M N
object..O U
data..V Z
,..Z [

Dictionary..\ f
<..f g
string..g m
,..m n
string..o u
>..u v
queryParams	..w Ç
=
..É Ñ
null
..Ö â
,
..â ä

Dictionary
..ã ï
<
..ï ñ
string
..ñ ú
,
..ú ù
string
..û §
>
..§ •
headers
..¶ ≠
=
..Æ Ø
null
..∞ ¥
)
..¥ µ
{// 
try00 
{11 	
var22 
request22 
=22 #
CreatePostAsJsonRequest22 1
(221 2
url222 5
,225 6
data227 ;
,22; <
queryParams22= H
,22H I
headers22J Q
)22Q R
;22R S
var33 
response33 
=33 
await33  

httpClient33! +
.33+ ,
	SendAsync33, 5
(335 6
request336 =
)33= >
;33> ?
if44 
(44 
response44 
.44 
IsSuccessStatusCode44 ,
)44, -
{55 
return66 
await66 
ReadAsAsync66 (
<66( )
T66) *
>66* +
(66+ ,
response66, 4
)664 5
;665 6
}77 
return99 
default99 
(99 
T99 
)99 
;99 
}:: 	
catch;; 
(;; 
	Exception;; 
ex;; 
);; 
{<< 	
Console== 
.== 
	WriteLine== 
(== 
ex==  
.==  !
Message==! (
)==( )
;==) *
throw>> 
;>> 
}?? 	
}@@ 
publicBB 

asyncBB 
TaskBB 
<BB 
TBB 
>BB %
PostAsFormUrlEncodedAsyncBB 2
<BB2 3
TBB3 4
>BB4 5
(BB5 6

HttpClientBB6 @

httpClientBBA K
,BBK L
stringBBM S
urlBBT W
,BBW X

DictionaryBBY c
<BBc d
stringBBd j
,BBj k
stringBBl r
>BBr s
dataBBt x
,BBx y

Dictionary	BBz Ñ
<
BBÑ Ö
string
BBÖ ã
,
BBã å
string
BBç ì
>
BBì î
queryParams
BBï †
=
BB° ¢
null
BB£ ß
,
BBß ®

Dictionary
BB© ≥
<
BB≥ ¥
string
BB¥ ∫
,
BB∫ ª
string
BBº ¬
>
BB¬ √
headers
BBƒ À
=
BBÃ Õ
null
BBŒ “
)
BB“ ”
{CC 
tryDD 
{EE 	
varFF 
requestFF 
=FF -
!CreatePostAsFormUrlEncodedRequestFF ;
(FF; <
urlFF< ?
,FF? @
dataFFA E
,FFE F
queryParamsFFG R
,FFR S
headersFFT [
)FF[ \
;FF\ ]
varGG 
responseGG 
=GG 
awaitGG  

httpClientGG! +
.GG+ ,
	SendAsyncGG, 5
(GG5 6
requestGG6 =
)GG= >
;GG> ?
ifHH 
(HH 
responseHH 
.HH 
IsSuccessStatusCodeHH ,
)HH, -
{II 
returnJJ 
awaitJJ 
ReadAsAsyncJJ (
<JJ( )
TJJ) *
>JJ* +
(JJ+ ,
responseJJ, 4
)JJ4 5
;JJ5 6
}KK 
returnMM 
defaultMM 
(MM 
TMM 
)MM 
;MM 
}NN 	
catchOO 
(OO 
	ExceptionOO 
exOO 
)OO 
{PP 	
ConsoleQQ 
.QQ 
	WriteLineQQ 
(QQ 
exQQ  
.QQ  !
MessageQQ! (
)QQ( )
;QQ) *
throwRR 
;RR 
}SS 	
}TT 
privateWW 
HttpRequestMessageWW #
CreatePostAsJsonRequestWW 6
(WW6 7
stringWW7 =
urlWW> A
,WWA B
objectWWC I
dataWWJ N
,WWN O

DictionaryWWP Z
<WWZ [
stringWW[ a
,WWa b
stringWWc i
>WWi j
queryParamsWWk v
,WWv w

Dictionary	WWx Ç
<
WWÇ É
string
WWÉ â
,
WWâ ä
string
WWã ë
>
WWë í
headers
WWì ö
)
WWö õ
{XX 
varZZ 
dataAsStringZZ 
=ZZ 
JsonSerializerZZ )
.ZZ) *
	SerializeZZ* 3
(ZZ3 4
dataZZ4 8
)ZZ8 9
;ZZ9 :
var[[ 
content[[ 
=[[ 
new[[ 
StringContent[[ '
([[' (
dataAsString[[( 4
,[[4 5
System[[6 <
.[[< =
Text[[= A
.[[A B
Encoding[[B J
.[[J K
UTF8[[K O
,[[O P
$str[[Q c
)[[c d
;[[d e
var\\ 
request\\ 
=\\ 
new\\ 
HttpRequestMessage\\ ,
(\\, -

HttpMethod\\- 7
.\\7 8
Post\\8 <
,\\< =
url\\> A
)\\A B
{]] 	
Content^^ 
=^^ 
content^^ 
,^^ 
}__ 	
;__	 

if`` 

(`` 
headers`` 
!=`` 
null`` 
)`` 
{aa 	
foreachbb 
(bb 
KeyValuePairbb !
<bb! "
stringbb" (
,bb( )
stringbb* 0
>bb0 1
entrybb2 7
inbb8 :
headersbb; B
)bbB C
{cc 
requestdd 
.dd 
Headersdd 
.dd  
Adddd  #
(dd# $
entrydd$ )
.dd) *
Keydd* -
,dd- .
entrydd/ 4
.dd4 5
Valuedd5 :
)dd: ;
;dd; <
}ee 
}ff 	
returnhh 
requesthh 
;hh 
}ii 
privatekk 
HttpRequestMessagekk -
!CreatePostAsFormUrlEncodedRequestkk @
(kk@ A
stringkkA G
urlkkH K
,kkK L

DictionarykkM W
<kkW X
stringkkX ^
,kk^ _
stringkk` f
>kkf g
datakkh l
,kkl m

Dictionarykkn x
<kkx y
stringkky 
,	kk Ä
string
kkÅ á
>
kká à
queryParams
kkâ î
,
kkî ï

Dictionary
kkñ †
<
kk† °
string
kk° ß
,
kkß ®
string
kk© Ø
>
kkØ ∞
headers
kk± ∏
)
kk∏ π
{ll 
varnn 
requestnn 
=nn 
newnn 
HttpRequestMessagenn ,
(nn, -

HttpMethodnn- 7
.nn7 8
Postnn8 <
,nn< =
urlnn> A
)nnA B
{oo 	
Contentpp 
=pp 
newpp !
FormUrlEncodedContentpp /
(pp/ 0
datapp0 4
)pp4 5
,pp5 6
}qq 	
;qq	 

ifrr 

(rr 
headersrr 
!=rr 
nullrr 
)rr 
{ss 	
foreachtt 
(tt 
KeyValuePairtt !
<tt! "
stringtt" (
,tt( )
stringtt* 0
>tt0 1
entrytt2 7
intt8 :
headerstt; B
)ttB C
{uu 
requestvv 
.vv 
Headersvv 
.vv  
Addvv  #
(vv# $
entryvv$ )
.vv) *
Keyvv* -
,vv- .
entryvv/ 4
.vv4 5
Valuevv5 :
)vv: ;
;vv; <
}ww 
}xx 	
returnzz 
requestzz 
;zz 
}{{ 
private}} 
HttpRequestMessage}} 
CreateGetRequest}} /
(}}/ 0
string}}0 6
url}}7 :
,}}: ;

Dictionary}}< F
<}}F G
string}}G M
,}}M N
string}}O U
>}}U V
queryParams}}W b
,}}b c

Dictionary}}d n
<}}n o
string}}o u
,}}u v
string}}w }
>}}} ~
headers	}} Ü
)
}}Ü á
{~~ 
var
ÄÄ 
request
ÄÄ 
=
ÄÄ 
new
ÄÄ  
HttpRequestMessage
ÄÄ ,
(
ÄÄ, -

HttpMethod
ÄÄ- 7
.
ÄÄ7 8
Get
ÄÄ8 ;
,
ÄÄ; <
url
ÄÄ= @
)
ÄÄ@ A
;
ÄÄA B
foreach
ÅÅ 
(
ÅÅ 
KeyValuePair
ÅÅ 
<
ÅÅ 
string
ÅÅ $
,
ÅÅ$ %
string
ÅÅ& ,
>
ÅÅ, -
entry
ÅÅ. 3
in
ÅÅ4 6
headers
ÅÅ7 >
)
ÅÅ> ?
{
ÇÇ 	
request
ÉÉ 
.
ÉÉ 
Headers
ÉÉ 
.
ÉÉ 
Add
ÉÉ 
(
ÉÉ  
entry
ÉÉ  %
.
ÉÉ% &
Key
ÉÉ& )
,
ÉÉ) *
entry
ÉÉ+ 0
.
ÉÉ0 1
Value
ÉÉ1 6
)
ÉÉ6 7
;
ÉÉ7 8
}
ÑÑ 	
return
ÜÜ 
request
ÜÜ 
;
ÜÜ 
}
áá 
private
ââ 
async
ââ 
Task
ââ 
<
ââ 
T
ââ 
>
ââ 
ReadAsAsync
ââ %
<
ââ% &
T
ââ& '
>
ââ' (
(
ââ( )!
HttpResponseMessage
ââ) <
response
ââ= E
)
ââE F
{
ää 
using
ãã 
var
ãã 
responseStream
ãã  
=
ãã! "
await
ãã# (
response
ãã) 1
.
ãã1 2
Content
ãã2 9
.
ãã9 :
ReadAsStreamAsync
ãã: K
(
ããK L
)
ããL M
;
ããM N
return
åå 
await
åå 
JsonSerializer
åå #
.
åå# $
DeserializeAsync
åå$ 4
<
åå4 5
T
åå5 6
>
åå6 7
(
åå7 8
responseStream
åå8 F
)
ååF G
;
ååG H
}
çç 
}êê ø'
c/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hash/PasswordHasher.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hash #
;# $
public		 
sealed		 
class		 
PasswordHasher		 "
:		# $
IPasswordHasher		% 4
{

 
private 
const 
int 
SaltSize 
=  
$num! #
;# $
private 
const 
int 
KeySize 
= 
$num  "
;" #
public 

PasswordHasher 
( 
IOptions "
<" #
HashingOptions# 1
>1 2
options3 :
): ;
{ 
Options 
= 
options 
. 
Value 
;  
} 
private 
HashingOptions 
Options "
{# $
get% (
;( )
}* +
public 

string 
Hash 
( 
string 
password &
)& '
{ 
using 
( 
var 
	algorithm 
= 
new "
Rfc2898DeriveBytes# 5
(5 6
password 
, 
SaltSize 
, 
Options 
. 

Iterations 
, 
HashAlgorithmName 
. 
SHA512 $
)$ %
)% &
{ 	
var 
key 
= 
Convert 
. 
ToBase64String ,
(, -
	algorithm- 6
.6 7
GetBytes7 ?
(? @
KeySize@ G
)G H
)H I
;I J
var 
salt 
= 
Convert 
. 
ToBase64String -
(- .
	algorithm. 7
.7 8
Salt8 <
)< =
;= >
return   
$"   
{   
Options   
.   

Iterations   (
}  ( )
$str  ) *
{  * +
salt  + /
}  / 0
$str  0 1
{  1 2
key  2 5
}  5 6
"  6 7
;  7 8
}!! 	
}"" 
public$$ 

($$ 
bool$$ 
Verified$$ 
,$$ 
bool$$ 
NeedsUpgrade$$  ,
)$$, -
Check$$. 3
($$3 4
string$$4 :
hash$$; ?
,$$? @
string$$A G
password$$H P
)$$P Q
{%% 
var&& 
parts&& 
=&& 
hash&& 
.&& 
Split&& 
(&& 
$char&& "
,&&" #
$num&&$ %
)&&% &
;&&& '
if(( 

((( 
parts(( 
.(( 
Length(( 
!=(( 
$num(( 
)(( 
{)) 	
throw** 
new** 
FormatException** %
(**% &
$str**& @
+**A B
$str++ E
)++E F
;++F G
},, 	
var.. 

iterations.. 
=.. 
Convert..  
...  !
ToInt32..! (
(..( )
parts..) .
[... /
$num../ 0
]..0 1
)..1 2
;..2 3
var// 
salt// 
=// 
Convert// 
.// 
FromBase64String// +
(//+ ,
parts//, 1
[//1 2
$num//2 3
]//3 4
)//4 5
;//5 6
var00 
key00 
=00 
Convert00 
.00 
FromBase64String00 *
(00* +
parts00+ 0
[000 1
$num001 2
]002 3
)003 4
;004 5
var22 
needsUpgrade22 
=22 

iterations22 %
!=22& (
Options22) 0
.220 1

Iterations221 ;
;22; <
using44 
(44 
var44 
	algorithm44 
=44 
new44 "
Rfc2898DeriveBytes44# 5
(445 6
password55 
,55 
salt66 
,66 

iterations77 
,77 
HashAlgorithmName88 
.88 
SHA51288 $
)88$ %
)88% &
{99 	
var:: 

keyToCheck:: 
=:: 
	algorithm:: &
.::& '
GetBytes::' /
(::/ 0
KeySize::0 7
)::7 8
;::8 9
var<< 
verified<< 
=<< 

keyToCheck<< %
.<<% &
SequenceEqual<<& 3
(<<3 4
key<<4 7
)<<7 8
;<<8 9
return>> 
(>> 
verified>> 
,>> 
needsUpgrade>> *
)>>* +
;>>+ ,
}?? 	
}@@ 
}AA Ç
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hash/IPasswordHasher.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hash #
;# $
public 
	interface 
IPasswordHasher  
{ 
string 

Hash 
( 
string 
password 
)  
;  !
( 
bool 	
Verified
 
, 
bool 
NeedsUpgrade %
)% &
Check' ,
(, -
string- 3
hash4 8
,8 9
string: @
passwordA I
)I J
;J K
} æ
c/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Hash/HashingOptions.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Hash #
;# $
public 
sealed 
class 
HashingOptions "
{ 
public 

const 
string 
Hashing 
=  !
$str" +
;+ ,
public 

int 

Iterations 
{ 
get 
;  
set! $
;$ %
}& '
=( )
$num* /
;/ 0
} ˝
u/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Crons/NotifyInactiveUserConsumerModel.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Crons $
;$ %
public 
class +
NotifyInactiveUserConsumerModel ,
{ 
public 

List 
< 
object 
> 
Data 
{ 
get "
;" #
set$ '
;' (
}) *
public		 

int		 
UserId		 
{		 
get		 
;		 
set		  
;		  !
}		" #
public 

short 
TenantId 
{ 
get 
;  
set! $
;$ %
}& '
} ü
p/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Crons/Jobs/NotifyInactiveUserJob.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Crons $
;$ %
[ '
DisallowConcurrentExecution 
] 
public 
class !
NotifyInactiveUserJob "
:# $
IJob% )
{ 
private 
readonly 
IWebHostEnvironment (
_env) -
;- .
private 
readonly 
IWebhookProvider %
_webhookProvider& 6
;6 7
public 
!
NotifyInactiveUserJob  
(  !
IWebHostEnvironment! 4
env5 8
,8 9
IWebhookProvider: J
webhookProviderK Z
)Z [
{ 
_env 
= 
env 
; 
_webhookProvider 
= 
webhookProvider *
;* +
} 
public 

async 
Task 
Execute 
(  
IJobExecutionContext 2
context3 :
): ;
{ 
await 
_webhookProvider 
. 
Send #
(# $
$"$ &
$str& C
{C D
_envD H
.H I
EnvironmentNameI X
}X Y
"Y Z
)Z [
;[ \
await.. 
_webhookProvider.. 
... 
Send.. #
(..# $
$"..$ &
$str..& A
{..A B
_env..B F
...F G
EnvironmentName..G V
}..V W
"..W X
)..X Y
;..Y Z
}// 
}00 ¨
c/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Crons/ICronProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Crons $
;$ %
public 
	interface 
ICronProvider 
{		 
Task 
	OneOffJob	 
< 
T 
> 
( 
IDictionary !
<! "
string" (
,( )
object* 0
>0 1
jobData2 9
)9 :
where 
T 
: 
IJob 
; 
} ˇ
b/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Providers/Crons/CronProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 
	Providers 
. 
Crons $
;$ %
public 
class 
CronProvider 
: 
ICronProvider )
{		 
private

 
readonly

 
ISchedulerFactory

 &
_schedulerFactory

' 8
;

8 9
public 

CronProvider 
( 
ISchedulerFactory )
schedulerFactory* :
): ;
{ 
_schedulerFactory 
= 
schedulerFactory ,
;, -
} 
public'' 

async'' 
Task'' 
	OneOffJob'' 
<''  
T''  !
>''! "
(''" #
IDictionary''# .
<''. /
string''/ 5
,''5 6
object''7 =
>''= >
jobData''? F
)''F G
where(( 
T(( 
:(( 
IJob(( 
{)) 

IScheduler** 
sched** 
=** 
await**  
_schedulerFactory**! 2
.**2 3
GetScheduler**3 ?
(**? @
)**@ A
;**A B
var,, 
jobKey,, 
=,, 
typeof,, 
(,, 
T,, 
),, 
.,, 
Name,, #
;,,# $
var.. 
job.. 
=.. 

JobBuilder.. 
... 
Create.. #
<..# $
T..$ %
>..% &
(..& '
)..' (
.// 
WithIdentity// 
(// 
jobKey//  
)//  !
.00 
Build00 
(00 
)00 
;00 
var22 
replace22 
=22 
true22 
;22 
var33 
durable33 
=33 
true33 
;33 
await44 
sched44 
.44 
AddJob44 
(44 
job44 
,44 
replace44  '
,44' (
durable44) 0
)440 1
;441 2
await66 
sched66 
.66 

TriggerJob66 
(66 
new66 "
JobKey66# )
(66) *
jobKey66* 0
)660 1
,661 2
new663 6

JobDataMap667 A
(66A B
jobData66B I
)66I J
)66J K
;66K L
}@@ 
}AA ¥
\/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/IUnitOfWork.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface 
IUnitOfWork 
: 
IDisposable *
{ 
bool 
Commit	 
( 
) 
; 
} ü
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Events/CustomerRegisteredEvent.cs
	namespace 	
DDD
 
. 
Domain 
. 
Events 
; 
public 
class #
CustomerRegisteredEvent $
:% &
Event' ,
{ 
public		 
#
CustomerRegisteredEvent		 "
(		" #
Guid		# '
id		( *
,		* +
string		, 2
name		3 7
,		7 8
string		9 ?
email		@ E
,		E F
DateTime		G O
	birthDate		P Y
)		Y Z
{

 
Id 

= 
id 
; 
Name 
= 
name 
; 
Email 
= 
email 
; 
	BirthDate 
= 
	birthDate 
; 
AggregateId 
= 
id 
; 
} 
public 

Guid 
Id 
{ 
get 
; 
set 
; 
}  
public 

string 
Name 
{ 
get 
; 
private %
set& )
;) *
}+ ,
public 

string 
Email 
{ 
get 
; 
private &
set' *
;* +
}, -
public 

DateTime 
	BirthDate 
{ 
get  #
;# $
private% ,
set- 0
;0 1
}2 3
} Ü
U/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Models/Customer.cs
	namespace 	
DDD
 
. 
Domain 
. 
Models 
; 
public 
class 
Customer 
: 
EntityAudit #
{ 
public		 

Customer		 
(		 
Guid		 
id		 
,		 
string		 #
name		$ (
,		( )
string		* 0
email		1 6
,		6 7
DateTime		8 @
	birthDate		A J
)		J K
{

 
Id 

= 
id 
; 
Name 
= 
name 
; 
Email 
= 
email 
; 
	BirthDate 
= 
	birthDate 
; 
} 
	protected 
Customer 
( 
) 
{ 
} 
public 

string 
Name 
{ 
get 
; 
private %
set& )
;) *
}+ ,
public 

string 
Email 
{ 
get 
; 
private &
set' *
;* +
}, -
public 

DateTime 
	BirthDate 
{ 
get  #
;# $
private% ,
set- 0
;0 1
}2 3
} É
V/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/IUser.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface 
IUser 
{ 
string 

Name 
{ 
get 
; 
} 
bool

 
IsAuthenticated

	 
(

 
)

 
;

 
IEnumerable 
< 
Claim 
> 
GetClaimsIdentity (
(( )
)) *
;* +
} ä
_/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/ISpecification.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface 
ISpecification 
<  
T  !
>! "
{ 

Expression		 
<		 
Func		 
<		 
T		 
,		 
bool		 
>		 
>		 
Criteria		 &
{		' (
get		) ,
;		, -
}		. /
List 
< 	

Expression	 
< 
Func 
< 
T 
, 
object "
>" #
># $
>$ %
Includes& .
{/ 0
get1 4
;4 5
}6 7
List 
< 	
string	 
> 
IncludeStrings 
{  !
get" %
;% &
}' (

Expression 
< 
Func 
< 
T 
, 
object 
> 
> 
OrderBy  '
{( )
get* -
;- .
}/ 0

Expression 
< 
Func 
< 
T 
, 
object 
> 
> 
OrderByDescending  1
{2 3
get4 7
;7 8
}9 :

Expression 
< 
Func 
< 
T 
, 
object 
> 
> 
GroupBy  '
{( )
get* -
;- .
}/ 0
int 
Take 
{ 
get 
; 
} 
int 
Skip 
{ 
get 
; 
} 
bool 
IsPagingEnabled	 
{ 
get 
; 
}  !
} ¢
\/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/IRepository.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface 
IRepository 
< 
TEntity $
>$ %
:& '
IDisposable( 3
where 	
TEntity
 
: 
class 
{ 
void		 
Add			 
(		 
TEntity		 
obj		 
)		 
;		 
TEntity 
GetById 
( 
Guid 
id 
) 
; 

IQueryable 
< 
TEntity 
> 
GetAll 
( 
)  
;  !

IQueryable 
< 
TEntity 
> 
GetAll 
( 
ISpecification -
<- .
TEntity. 5
>5 6
spec7 ;
); <
;< =

IQueryable 
< 
TEntity 
> 
GetAllSoftDeleted )
() *
)* +
;+ ,
void 
Update	 
( 
TEntity 
obj 
) 
; 
void 
Remove	 
( 
Guid 
id 
) 
; 
int 
SaveChanges 
( 
) 
; 
} À	
e/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/IOfficeInfraProvider.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface  
IOfficeInfraProvider %
{ 
	DataTable		 
ToDataTable		 
<		 
T		 
>		 
(		 
IList		 "
<		" #
T		# $
>		$ %
data		& *
)		* +
;		+ ,
void

 $
CreateSheetFromDataTable

	 !
(

! "
	IWorkbook

" +
workbook

, 4
,

4 5
int

6 9
dataTableIndex

: H
,

H I
	DataTable

J S
	dataTable

T ]
,

] ^
IList

_ d
<

d e
ExcelFormat

e p
>

p q
formats

r y
)

y z
;

z {
string 

ExportExcel 
( 
DataSet 
dataSet &
,& '
IList( -
<- .
ExcelFormat. 9
>9 :
formats; B
,B C
stringD J
fileNameK S
)S T
;T U
} ß
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Interfaces/ICustomerRepository.cs
	namespace 	
DDD
 
. 
Domain 
. 

Interfaces 
;  
public 
	interface 
ICustomerRepository $
:% &
IRepository' 2
<2 3
Customer3 ;
>; <
{ 
Customer 

GetByEmail 
( 
string 
email $
)$ %
;% &
} ñ
a/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Events/CustomerUpdatedEvent.cs
	namespace 	
DDD
 
. 
Domain 
. 
Events 
; 
public 
class  
CustomerUpdatedEvent !
:" #
Event$ )
{ 
public		 
 
CustomerUpdatedEvent		 
(		  
Guid		  $
id		% '
,		' (
string		) /
name		0 4
,		4 5
string		6 <
email		= B
,		B C
DateTime		D L
	birthDate		M V
)		V W
{

 
Id 

= 
id 
; 
Name 
= 
name 
; 
Email 
= 
email 
; 
	BirthDate 
= 
	birthDate 
; 
AggregateId 
= 
id 
; 
} 
public 

Guid 
Id 
{ 
get 
; 
set 
; 
}  
public 

string 
Name 
{ 
get 
; 
private %
set& )
;) *
}+ ,
public 

string 
Email 
{ 
get 
; 
private &
set' *
;* +
}, -
public 

DateTime 
	BirthDate 
{ 
get  #
;# $
private% ,
set- 0
;0 1
}2 3
} é
a/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Events/CustomerRemovedEvent.cs
	namespace 	
DDD
 
. 
Domain 
. 
Events 
; 
public 
class  
CustomerRemovedEvent !
:" #
Event$ )
{ 
public		 
 
CustomerRemovedEvent		 
(		  
Guid		  $
id		% '
)		' (
{

 
Id 

= 
id 
; 
AggregateId 
= 
id 
; 
} 
public 

Guid 
Id 
{ 
get 
; 
set 
; 
}  
} ±
h/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/EventHandlers/CustomerEventHandler.cs
	namespace 	
DDD
 
. 
Domain 
. 
EventHandlers "
;" #
public

 
class

  
CustomerEventHandler

 !
:

" # 
INotificationHandler 
< #
CustomerRegisteredEvent 0
>0 1
,1 2 
INotificationHandler 
<  
CustomerUpdatedEvent -
>- .
,. / 
INotificationHandler 
<  
CustomerRemovedEvent -
>- .
{ 
public 

Task 
Handle 
(  
CustomerUpdatedEvent +
message, 3
,3 4
CancellationToken5 F
cancellationTokenG X
)X Y
{ 
return 
Task 
. 
CompletedTask !
;! "
} 
public 

Task 
Handle 
( #
CustomerRegisteredEvent .
message/ 6
,6 7
CancellationToken8 I
cancellationTokenJ [
)[ \
{ 
return 
Task 
. 
CompletedTask !
;! "
} 
public 

Task 
Handle 
(  
CustomerRemovedEvent +
message, 3
,3 4
CancellationToken5 F
cancellationTokenG X
)X Y
{ 
return!! 
Task!! 
.!! 
CompletedTask!! !
;!!! "
}"" 
}## Ü
Z/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Common/Utils/ThrowIf.cs
	namespace 	
DDD
 
. 
Domain 
. 
Common 
. 
Utils !
;! "
public 
static 
class 
ThrowIf 
{ 
public 

static 
class 
Argument  
{ 
public		 
static		 
void		 
IsNull		 !
<		! "
T		" #
>		# $
(		$ %
T		% &
argument		' /
)		/ 0
{

 	
if 
( 
argument 
is 
null  
)  !
{ 
throw 
new !
ArgumentNullException /
(/ 0
typeof0 6
(6 7
T7 8
)8 9
.9 :
Name: >
)> ?
;? @
} 
} 	
} 
} È
g/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Common/Extensions/StringExtension.cs
	namespace 	
DDD
 
. 
Domain 
. 
Common 
. 

Extensions &
;& '
public 
static 
class 
StringExtension #
{ 
public 

static 
int 
	WordCount 
(  
this  $
string% +
str, /
)/ 0
{ 
return		 
str		 
.		 
Split		 
(		 
new

 
char

 
[

 
]

 
{

 
$char

 
,

 
$char

 !
,

! "
$char

# &
}

' (
,

( )
StringSplitOptions 
. 
RemoveEmptyEntries 1
)1 2
.2 3
Length3 9
;9 :
} 
} Ñ
o/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Common/Exceptions/EntityNotFoundException.cs
	namespace 	
DDD
 
. 
Domain 
. 
Common 
. 

Exceptions &
;& '
public 
class #
EntityNotFoundException $
:% &
	Exception' 0
{ 
public 
#
EntityNotFoundException "
(" #
)# $
{ 
}		 
public 
#
EntityNotFoundException "
(" #
string# )
message* 1
)1 2
: 	
base
 
( 
message 
) 
{ 
} 
} ò
t/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Common/Exceptions/EntityAlreadyExistsException.cs
	namespace 	
DDD
 
. 
Domain 
. 
Common 
. 

Exceptions &
;& '
public 
class (
EntityAlreadyExistsException )
:* +
	Exception, 5
{ 
public 
(
EntityAlreadyExistsException '
(' (
)( )
{ 
}		 
public 
(
EntityAlreadyExistsException '
(' (
string( .
message/ 6
)6 7
: 	
base
 
( 
message 
) 
{ 
} 
} ˜
e/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Common/Constants/GlobalConstant.cs
	namespace 	
DDD
 
. 
Domain 
. 
Common 
. 
	Constants %
;% &
public 
static 
class 
GlobalConstant "
{ 
} ú
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Commands/UpdateCustomerCommand.cs
	namespace 	
DDD
 
. 
Domain 
. 
Commands 
; 
public 
class !
UpdateCustomerCommand "
:# $
CustomerCommand% 4
{ 
public		 
!
UpdateCustomerCommand		  
(		  !
Guid		! %
id		& (
,		( )
string		* 0
name		1 5
,		5 6
string		7 =
email		> C
,		C D
DateTime		E M
	birthDate		N W
)		W X
{

 
Id 

= 
id 
; 
Name 
= 
name 
; 
Email 
= 
email 
; 
	BirthDate 
= 
	birthDate 
; 
} 
public 

override 
bool 
IsValid  
(  !
)! "
{ 
ValidationResult 
= 
new +
UpdateCustomerCommandValidation >
(> ?
)? @
.@ A
ValidateA I
(I J
thisJ N
)N O
;O P
return 
ValidationResult 
.  
IsValid  '
;' (
} 
} Í
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Commands/RemoveCustomerCommand.cs
	namespace 	
DDD
 
. 
Domain 
. 
Commands 
; 
public 
class !
RemoveCustomerCommand "
:# $
CustomerCommand% 4
{ 
public		 
!
RemoveCustomerCommand		  
(		  !
Guid		! %
id		& (
)		( )
{

 
Id 

= 
id 
; 
AggregateId 
= 
id 
; 
} 
public 

override 
bool 
IsValid  
(  !
)! "
{ 
ValidationResult 
= 
new +
RemoveCustomerCommandValidation >
(> ?
)? @
.@ A
ValidateA I
(I J
thisJ N
)N O
;O P
return 
ValidationResult 
.  
IsValid  '
;' (
} 
} ¡

i/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Commands/RegisterNewCustomerCommand.cs
	namespace 	
DDD
 
. 
Domain 
. 
Commands 
; 
public 
class &
RegisterNewCustomerCommand '
:( )
CustomerCommand* 9
{ 
public		 
&
RegisterNewCustomerCommand		 %
(		% &
string		& ,
name		- 1
,		1 2
string		3 9
email		: ?
,		? @
DateTime		A I
	birthDate		J S
)		S T
{

 
Name 
= 
name 
; 
Email 
= 
email 
; 
	BirthDate 
= 
	birthDate 
; 
} 
public 

override 
bool 
IsValid  
(  !
)! "
{ 
ValidationResult 
= 
new 0
$RegisterNewCustomerCommandValidation C
(C D
)D E
.E F
ValidateF N
(N O
thisO S
)S T
;T U
return 
ValidationResult 
.  
IsValid  '
;' (
} 
} ≥
^/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/Commands/CustomerCommand.cs
	namespace 	
DDD
 
. 
Domain 
. 
Commands 
; 
public 
abstract 
class 
CustomerCommand %
:& '
Command( /
{ 
public		 

Guid		 
Id		 
{		 
get		 
;		 
	protected		 #
set		$ '
;		' (
}		) *
public 

string 
Name 
{ 
get 
; 
	protected '
set( +
;+ ,
}- .
public 

string 
Email 
{ 
get 
; 
	protected (
set) ,
;, -
}. /
public 

DateTime 
	BirthDate 
{ 
get  #
;# $
	protected% .
set/ 2
;2 3
}4 5
} íH
l/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/CommandHandlers/CustomerCommandHandler.cs
	namespace 	
DDD
 
. 
Domain 
. 
CommandHandlers $
;$ %
public 
class "
CustomerCommandHandler #
:$ %
CommandHandler& 4
,4 5
IRequestHandler 
< &
RegisterNewCustomerCommand .
,. /
bool0 4
>4 5
,5 6
IRequestHandler 
< !
UpdateCustomerCommand )
,) *
bool+ /
>/ 0
,0 1
IRequestHandler 
< !
RemoveCustomerCommand )
,) *
bool+ /
>/ 0
{ 
private 
readonly 
ICustomerRepository (
_customerRepository) <
;< =
private 
readonly 
IMediatorHandler %
_bus& *
;* +
public 
"
CustomerCommandHandler !
(! "
ICustomerRepository 
customerRepository .
,. /
IUnitOfWork 
uow 
, 
IMediatorHandler 
bus 
,  
INotificationHandler 
< 
DomainNotification /
>/ 0
notifications1 >
)> ?
: 	
base
 
( 
uow 
, 
bus 
, 
notifications &
)& '
{ 
_customerRepository 
= 
customerRepository 0
;0 1
_bus   
=   
bus   
;   
}!! 
public## 

Task## 
<## 
bool## 
>## 
Handle## 
(## &
RegisterNewCustomerCommand## 7
message##8 ?
,##? @
CancellationToken##A R
cancellationToken##S d
)##d e
{$$ 
if%% 

(%% 
!%% 
message%% 
.%% 
IsValid%% 
(%% 
)%% 
)%% 
{&& 	"
NotifyValidationErrors'' "
(''" #
message''# *
)''* +
;''+ ,
return(( 
Task(( 
.(( 

FromResult(( "
(((" #
false((# (
)((( )
;(() *
})) 	
var++ 
customer++ 
=++ 
new++ 
Customer++ #
(++# $
Guid++$ (
.++( )
NewGuid++) 0
(++0 1
)++1 2
,++2 3
message++4 ;
.++; <
Name++< @
,++@ A
message++B I
.++I J
Email++J O
,++O P
message++Q X
.++X Y
	BirthDate++Y b
)++b c
;++c d
if-- 

(-- 
_customerRepository-- 
.--  

GetByEmail--  *
(--* +
customer--+ 3
.--3 4
Email--4 9
)--9 :
!=--; =
null--> B
)--B C
{.. 	
_bus// 
.// 

RaiseEvent// 
(// 
new// 
DomainNotification//  2
(//2 3
message//3 :
.//: ;
MessageType//; F
,//F G
$str//H u
)//u v
)//v w
;//w x
return00 
Task00 
.00 

FromResult00 "
(00" #
false00# (
)00( )
;00) *
}11 	
_customerRepository33 
.33 
Add33 
(33  
customer33  (
)33( )
;33) *
if55 

(55 
Commit55 
(55 
)55 
)55 
{66 	
_bus77 
.77 

RaiseEvent77 
(77 
new77 #
CustomerRegisteredEvent77  7
(777 8
customer778 @
.77@ A
Id77A C
,77C D
customer77E M
.77M N
Name77N R
,77R S
customer77T \
.77\ ]
Email77] b
,77b c
customer77d l
.77l m
	BirthDate77m v
)77v w
)77w x
;77x y
}88 	
return:: 
Task:: 
.:: 

FromResult:: 
(:: 
true:: #
)::# $
;::$ %
};; 
public== 

Task== 
<== 
bool== 
>== 
Handle== 
(== !
UpdateCustomerCommand== 2
message==3 :
,==: ;
CancellationToken==< M
cancellationToken==N _
)==_ `
{>> 
if?? 

(?? 
!?? 
message?? 
.?? 
IsValid?? 
(?? 
)?? 
)?? 
{@@ 	"
NotifyValidationErrorsAA "
(AA" #
messageAA# *
)AA* +
;AA+ ,
returnBB 
TaskBB 
.BB 

FromResultBB "
(BB" #
falseBB# (
)BB( )
;BB) *
}CC 	
varEE 
customerEE 
=EE 
newEE 
CustomerEE #
(EE# $
messageEE$ +
.EE+ ,
IdEE, .
,EE. /
messageEE0 7
.EE7 8
NameEE8 <
,EE< =
messageEE> E
.EEE F
EmailEEF K
,EEK L
messageEEM T
.EET U
	BirthDateEEU ^
)EE^ _
;EE_ `
varFF 
existingCustomerFF 
=FF 
_customerRepositoryFF 2
.FF2 3

GetByEmailFF3 =
(FF= >
customerFF> F
.FFF G
EmailFFG L
)FFL M
;FFM N
ifHH 

(HH 
existingCustomerHH 
!=HH 
nullHH  $
&&HH% '
existingCustomerHH( 8
.HH8 9
IdHH9 ;
!=HH< >
customerHH? G
.HHG H
IdHHH J
)HHJ K
{II 	
ifJJ 
(JJ 
!JJ 
existingCustomerJJ !
.JJ! "
EqualsJJ" (
(JJ( )
customerJJ) 1
)JJ1 2
)JJ2 3
{KK 
_busLL 
.LL 

RaiseEventLL 
(LL  
newLL  #
DomainNotificationLL$ 6
(LL6 7
messageLL7 >
.LL> ?
MessageTypeLL? J
,LLJ K
$strLLL y
)LLy z
)LLz {
;LL{ |
returnMM 
TaskMM 
.MM 

FromResultMM &
(MM& '
falseMM' ,
)MM, -
;MM- .
}NN 
}OO 	
_customerRepositoryQQ 
.QQ 
UpdateQQ "
(QQ" #
customerQQ# +
)QQ+ ,
;QQ, -
ifSS 

(SS 
CommitSS 
(SS 
)SS 
)SS 
{TT 	
_busUU 
.UU 

RaiseEventUU 
(UU 
newUU  
CustomerUpdatedEventUU  4
(UU4 5
customerUU5 =
.UU= >
IdUU> @
,UU@ A
customerUUB J
.UUJ K
NameUUK O
,UUO P
customerUUQ Y
.UUY Z
EmailUUZ _
,UU_ `
customerUUa i
.UUi j
	BirthDateUUj s
)UUs t
)UUt u
;UUu v
}VV 	
returnXX 
TaskXX 
.XX 

FromResultXX 
(XX 
trueXX #
)XX# $
;XX$ %
}YY 
public[[ 

Task[[ 
<[[ 
bool[[ 
>[[ 
Handle[[ 
([[ !
RemoveCustomerCommand[[ 2
message[[3 :
,[[: ;
CancellationToken[[< M
cancellationToken[[N _
)[[_ `
{\\ 
if]] 

(]] 
!]] 
message]] 
.]] 
IsValid]] 
(]] 
)]] 
)]] 
{^^ 	"
NotifyValidationErrors__ "
(__" #
message__# *
)__* +
;__+ ,
return`` 
Task`` 
.`` 

FromResult`` "
(``" #
false``# (
)``( )
;``) *
}aa 	
_customerRepositorycc 
.cc 
Removecc "
(cc" #
messagecc# *
.cc* +
Idcc+ -
)cc- .
;cc. /
ifee 

(ee 
Commitee 
(ee 
)ee 
)ee 
{ff 	
_busgg 
.gg 

RaiseEventgg 
(gg 
newgg  
CustomerRemovedEventgg  4
(gg4 5
messagegg5 <
.gg< =
Idgg= ?
)gg? @
)gg@ A
;ggA B
}hh 	
returnjj 
Taskjj 
.jj 

FromResultjj 
(jj 
truejj #
)jj# $
;jj$ %
}kk 
publicmm 

voidmm 
Disposemm 
(mm 
)mm 
{nn 
_customerRepositoryoo 
.oo 
Disposeoo #
(oo# $
)oo$ %
;oo% &
}pp 
}qq ∂
d/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/CommandHandlers/CommandHandler.cs
	namespace 	
DDD
 
. 
Domain 
. 
CommandHandlers $
;$ %
public

 
class

 
CommandHandler

 
{ 
private 
readonly 
IUnitOfWork  
_uow! %
;% &
private 
readonly 
IMediatorHandler %
_bus& *
;* +
private 
readonly %
DomainNotificationHandler .
_notifications/ =
;= >
public 

CommandHandler 
( 
IUnitOfWork %
uow& )
,) *
IMediatorHandler+ ;
bus< ?
,? @ 
INotificationHandlerA U
<U V
DomainNotificationV h
>h i
notificationsj w
)w x
{ 
_uow 
= 
uow 
; 
_notifications 
= 
( %
DomainNotificationHandler 3
)3 4
notifications4 A
;A B
_bus 
= 
bus 
; 
} 
public 

bool 
Commit 
( 
) 
{ 
if 

( 
_notifications 
. 
HasNotifications +
(+ ,
), -
)- .
{ 	
return 
false 
; 
} 	
if 

( 
_uow 
. 
Commit 
( 
) 
) 
{ 	
return   
true   
;   
}!! 	
_bus## 
.## 

RaiseEvent## 
(## 
new## 
DomainNotification## .
(##. /
$str##/ 7
,##7 8
$str##9 d
)##d e
)##e f
;##f g
return$$ 
false$$ 
;$$ 
}%% 
	protected'' 
void'' "
NotifyValidationErrors'' )
('') *
Command''* 1
message''2 9
)''9 :
{(( 
foreach)) 
()) 
var)) 
error)) 
in)) 
message)) %
.))% &
ValidationResult))& 6
.))6 7
Errors))7 =
)))= >
{** 	
_bus++ 
.++ 

RaiseEvent++ 
(++ 
new++ 
DomainNotification++  2
(++2 3
message++3 :
.++: ;
MessageType++; F
,++F G
error++H M
.++M N
ErrorMessage++N Z
)++Z [
)++[ \
;++\ ]
},, 	
}-- 
}.. õ
L/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Domain/archor.cs
	namespace 	
DDD
 
. 
Domain 
{ 
public 

class #
DomainAssemblyReference (
{) *
}* +
} 