≈
l/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/JwtToken.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
class 
JwtToken 
{ 
public 

string 
JwtId 
{ 
get 
; 
set "
;" #
}$ %
public 

string 
AccessToken 
{ 
get  #
;# $
set% (
;( )
}* +
} ◊
í/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/LoginWithRecoveryCodeViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class *
LoginWithRecoveryCodeViewModel +
{ 
[ 
Required 
] 
[ 
DataType 
( 
DataType 
. 
Text 
) 
] 
[		 
Display		 
(		 
Name		 
=		 
$str		 #
)		# $
]		$ %
public

 

string

 
RecoveryCode

 
{

  
get

! $
;

$ %
set

& )
;

) *
}

+ ,
} Ñ
â/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/LoginWith2faViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class !
LoginWith2faViewModel "
{ 
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
ErrorMessage !
=" #
$str$ b
,b c
MinimumLengthd q
=r s
$numt u
)u v
]v w
[		 
DataType		 
(		 
DataType		 
.		 
Text		 
)		 
]		 
[

 
Display

 
(

 
Name

 
=

 
$str

 (
)

( )
]

) *
public 

string 
TwoFactorCode 
{  !
get" %
;% &
set' *
;* +
}, -
[ 
Display 
( 
Name 
= 
$str +
)+ ,
], -
public 

bool 
RememberMachine 
{  !
get" %
;% &
set' *
;* +
}, -
public 

bool 

RememberMe 
{ 
get  
;  !
set" %
;% &
}' (
} Ë0
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/JwtFactory.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
class 

JwtFactory 
: 
IJwtFactory %
{ 
private 
readonly 
JwtIssuerOptions %
_jwtOptions& 1
;1 2
public 


JwtFactory 
( 
IOptions 
< 
JwtIssuerOptions /
>/ 0

jwtOptions1 ;
); <
{ 
_jwtOptions 
= 

jwtOptions  
.  !
Value! &
;& '!
ThrowIfInvalidOptions 
( 
_jwtOptions )
)) *
;* +
} 
public 

async 
Task 
< 
JwtToken 
> 
GenerateJwtToken  0
(0 1
ClaimsIdentity1 ?
claimsIdentity@ N
)N O
{ 
claimsIdentity 
. 
	AddClaims  
(  !
new! $
Claim% *
[* +
]+ ,
{ 	
new 
Claim 
( #
JwtRegisteredClaimNames -
.- .
Jti. 1
,1 2
await3 8
_jwtOptions9 D
.D E
JtiGeneratorE Q
(Q R
)R S
)S T
,T U
new 
Claim 
( #
JwtRegisteredClaimNames -
.- .
Iat. 1
,1 2
ToUnixEpochDate3 B
(B C
_jwtOptionsC N
.N O
IssuedAtO W
)W X
.X Y
ToStringY a
(a b
)b c
,c d
ClaimValueTypese t
.t u
	Integer64u ~
)~ 
,	 Ä
} 	
)	 

;
 
var   
tokenHandler   
=   
new   #
JwtSecurityTokenHandler   6
(  6 7
)  7 8
;  8 9
var!! 
token!! 
=!! 
tokenHandler!!  
.!!  !
CreateToken!!! ,
(!!, -
new!!- 0#
SecurityTokenDescriptor!!1 H
{"" 	
Issuer## 
=## 
_jwtOptions##  
.##  !
Issuer##! '
,##' (
Audience$$ 
=$$ 
_jwtOptions$$ "
.$$" #
Audience$$# +
,$$+ ,
Subject%% 
=%% 
claimsIdentity%% $
,%%$ %
	NotBefore&& 
=&& 
_jwtOptions&& #
.&&# $
	NotBefore&&$ -
,&&- .
Expires'' 
='' 
_jwtOptions'' !
.''! "

Expiration''" ,
,'', -
SigningCredentials(( 
=((  
_jwtOptions((! ,
.((, -
SigningCredentials((- ?
,((? @
})) 	
)))	 

;))
 
return++ 
new++ 
JwtToken++ 
{,, 	
JwtId-- 
=-- 
token-- 
.-- 
Id-- 
,-- 
AccessToken.. 
=.. 
tokenHandler.. &
...& '

WriteToken..' 1
(..1 2
token..2 7
)..7 8
,..8 9
}// 	
;//	 

}00 
private22 
static22 
void22 !
ThrowIfInvalidOptions22 -
(22- .
JwtIssuerOptions22. >
options22? F
)22F G
{33 
if44 

(44 
options44 
==44 
null44 
)44 
{55 	
throw66 
new66 !
ArgumentNullException66 +
(66+ ,
nameof66, 2
(662 3
options663 :
)66: ;
)66; <
;66< =
}77 	
if99 

(99 
options99 
.99 
ValidFor99 
<=99 
TimeSpan99  (
.99( )
Zero99) -
)99- .
{:: 	
throw;; 
new;; 
ArgumentException;; '
(;;' (
$str;;( F
,;;F G
nameof;;H N
(;;N O
JwtIssuerOptions;;O _
.;;_ `
ValidFor;;` h
);;h i
);;i j
;;;j k
}<< 	
if>> 

(>> 
options>> 
.>> 
SigningCredentials>> &
==>>' )
null>>* .
)>>. /
{?? 	
throw@@ 
new@@ !
ArgumentNullException@@ +
(@@+ ,
nameof@@, 2
(@@2 3
JwtIssuerOptions@@3 C
.@@C D
SigningCredentials@@D V
)@@V W
)@@W X
;@@X Y
}AA 	
ifCC 

(CC 
optionsCC 
.CC 
JtiGeneratorCC  
==CC! #
nullCC$ (
)CC( )
{DD 	
throwEE 
newEE !
ArgumentNullExceptionEE +
(EE+ ,
nameofEE, 2
(EE2 3
JwtIssuerOptionsEE3 C
.EEC D
JtiGeneratorEED P
)EEP Q
)EEQ R
;EER S
}FF 	
}GG 
privateJJ 
staticJJ 
longJJ 
ToUnixEpochDateJJ '
(JJ' (
DateTimeJJ( 0
dateJJ1 5
)JJ5 6
=>KK 
(KK	 

longKK
 
)KK 
MathKK 
.KK 
RoundKK 
(KK 
(KK 
dateKK 
.KK  
ToUniversalTimeKK  /
(KK/ 0
)KK0 1
-KK2 3
newLL 
DateTimeOffsetLL -
(LL- .
$numLL. 2
,LL2 3
$numLL4 5
,LL5 6
$numLL7 8
,LL8 9
$numLL: ;
,LL; <
$numLL= >
,LL> ?
$numLL@ A
,LLA B
TimeSpanLLC K
.LLK L
ZeroLLL P
)LLP Q
)LLQ R
.MM 
TotalSecondsMM '
)MM' (
;MM( )
}NN Œ
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/ISmsSender.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
	interface 

ISmsSender 
{ 
Task 
SendSmsAsync	 
( 
string 
number #
,# $
string% +
message, 3
)3 4
;4 5
} ‡
o/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/IJwtFactory.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
	interface 
IJwtFactory 
{ 
Task 
< 	
JwtToken	 
> 
GenerateJwtToken #
(# $
ClaimsIdentity$ 2
claimsIdentity3 A
)A B
;B C
}		 ã
p/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/IEmailSender.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
	interface 
IEmailSender 
{ 
Task 
SendEmailAsync	 
( 
string 
email $
,$ %
string& ,
subject- 4
,4 5
string6 <
message= D
)D E
;E F
} ¥
x/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/AuthSMSMessageSender.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
class  
AuthSMSMessageSender !
:" #

ISmsSender$ .
{ 
public 

Task 
SendSmsAsync 
( 
string #
number$ *
,* +
string, 2
message3 :
): ;
{ 
return

 
Task

 
.

 

FromResult

 
(

 
$num

  
)

  !
;

! "
} 
} Û
z/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Services/AuthEmailMessageSender.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Services* 2
;2 3
public 
class "
AuthEmailMessageSender #
:$ %
IEmailSender& 2
{ 
public 

Task 
SendEmailAsync 
( 
string %
email& +
,+ ,
string- 3
subject4 ;
,; <
string= C
messageD K
)K L
{ 
return

 
Task

 
.

 

FromResult

 
(

 
$num

  
)

  !
;

! "
} 
} Í
Ä/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/RoleViewModels/CreateViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
RoleViewModels1 ?
;? @
public 
class 
CreateViewModel 
{ 
public 

string 
Name 
{ 
get 
; 
set !
;! "
}# $
} Å
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/RefreshToken.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
;0 1
public 
class 
RefreshToken 
{ 
[ 
Key 
] 	
public		 

string		 
Token		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
public 

string 
JwtId 
{ 
get 
; 
set "
;" #
}$ %
public 

DateTime 
CreationDate  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

DateTime 

ExpiryDate 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 

bool 
Used 
{ 
get 
; 
set 
;  
}! "
public 

bool 
Invalidated 
{ 
get !
;! "
set# &
;& '
}( )
public 

string 
UserId 
{ 
get 
; 
set  #
;# $
}% &
} ⁄
ì/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/TwoFactorAuthenticationViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class ,
 TwoFactorAuthenticationViewModel -
{ 
public 

bool 
HasAuthenticator  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

int 
RecoveryCodesLeft  
{! "
get# &
;& '
set( +
;+ ,
}- .
public		 

bool		 
Is2faEnabled		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
}

 √
á/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/SetPasswordViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class  
SetPasswordViewModel !
{ 
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
ErrorMessage #
=$ %
$str& d
,d e
MinimumLengthf s
=t u
$numv w
)w x
]x y
[		 
DataType		 
(		 
DataType		 
.		 
Password		 
)		  
]		  !
[

 
Display

 
(

 
Name

 
=

 
$str

 "
)

" #
]

# $
public 

string 
NewPassword 
{ 
get  #
;# $
set% (
;( )
}* +
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str *
)* +
]+ ,
[ 
Compare 
( 
$str 
, 
ErrorMessage (
=) *
$str+ e
)e f
]f g
public 

string 
ConfirmPassword !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 

string 
StatusMessage 
{  !
get" %
;% &
set' *
;* +
}, -
} †
á/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/RemoveLoginViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class  
RemoveLoginViewModel !
{ 
public 

string 
LoginProvider 
{  !
get" %
;% &
set' *
;* +
}, -
public 

string 
ProviderKey 
{ 
get  #
;# $
set% (
;( )
}* +
} å
Å/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/IndexViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class 
IndexViewModel 
{ 
public 

string 
Username 
{ 
get  
;  !
set" %
;% &
}' (
public		 

bool		 
IsEmailConfirmed		  
{		! "
get		# &
;		& '
set		( +
;		+ ,
}		- .
[ 
Required 
] 
[ 
EmailAddress 
] 
public 

string 
Email 
{ 
get 
; 
set "
;" #
}$ %
[ 
Phone 

]
 
[ 
Display 
( 
Name 
= 
$str "
)" #
]# $
public 

string 
PhoneNumber 
{ 
get  #
;# $
set% (
;( )
}* +
public 

string 
StatusMessage 
{  !
get" %
;% &
set' *
;* +
}, -
} ≥
ë/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/GenerateRecoveryCodesViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class *
GenerateRecoveryCodesViewModel +
{ 
public 

string 
[ 
] 
RecoveryCodes !
{" #
get$ '
;' (
set) ,
;, -
}. /
} ‡	
ä/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/ExternalLoginsViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class #
ExternalLoginsViewModel $
{		 
public

 

IList

 
<

 
UserLoginInfo

 
>

 
CurrentLogins

  -
{

. /
get

0 3
;

3 4
set

5 8
;

8 9
}

: ;
public 

IList 
<  
AuthenticationScheme %
>% &
OtherLogins' 2
{3 4
get5 8
;8 9
set: =
;= >
}? @
public 

bool 
ShowRemoveButton  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

string 
StatusMessage 
{  !
get" %
;% &
set' *
;* +
}, -
} Î
è/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/EnableAuthenticatorViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class (
EnableAuthenticatorViewModel )
{ 
[ 
Required 
] 
[		 
StringLength		 
(		 
$num		 
,		 
ErrorMessage		 "
=		# $
$str		% c
,		c d
MinimumLength		e r
=		s t
$num		u v
)		v w
]		w x
[

 
DataType

 
(

 
DataType

 
.

 
Text

 
)

 
]

 
[ 
Display 
( 
Name 
= 
$str '
)' (
]( )
public 

string 
Code 
{ 
get 
; 
set !
;! "
}# $
[ 
ReadOnly 
( 
true 
) 
] 
public 

string 
	SharedKey 
{ 
get !
;! "
set# &
;& '
}( )
public 

string 
AuthenticatorUri "
{# $
get% (
;( )
set* -
;- .
}/ 0
} ≠
ä/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ManageViewModels/ChangePasswordViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
ManageViewModels1 A
;A B
public 
class #
ChangePasswordViewModel $
{ 
[ 
Required 
] 
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[		 
Display		 
(		 
Name		 
=		 
$str		 &
)		& '
]		' (
public

 

string

 
OldPassword

 
{

 
get

  #
;

# $
set

% (
;

( )
}

* +
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
ErrorMessage #
=$ %
$str& d
,d e
MinimumLengthf s
=t u
$numv w
)w x
]x y
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str "
)" #
]# $
public 

string 
NewPassword 
{ 
get  #
;# $
set% (
;( )
}* +
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str *
)* +
]+ ,
[ 
Compare 
( 
$str 
, 
ErrorMessage (
=) *
$str+ e
)e f
]f g
public 

string 
ConfirmPassword !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 

string 
StatusMessage 
{  !
get" %
;% &
set' *
;* +
}, -
} æ
l/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AspNetUser.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
;0 1
public

 
class

 

AspNetUser

 
:

 
IUser

 
{ 
private 
readonly  
IHttpContextAccessor )
	_accessor* 3
;3 4
public 


AspNetUser 
(  
IHttpContextAccessor *
accessor+ 3
)3 4
{ 
	_accessor 
= 
accessor 
; 
} 
public 

string 
Name 
=> 
	_accessor #
.# $
HttpContext$ /
./ 0
User0 4
.4 5
Identity5 =
.= >
Name> B
;B C
public 

bool 
IsAuthenticated 
(  
)  !
{ 
return 
	_accessor 
. 
HttpContext $
.$ %
User% )
.) *
Identity* 2
.2 3
IsAuthenticated3 B
;B C
} 
public 

IEnumerable 
< 
Claim 
> 
GetClaimsIdentity /
(/ 0
)0 1
{ 
return 
	_accessor 
. 
HttpContext $
.$ %
User% )
.) *
Claims* 0
;0 1
} 
} ¿
q/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/ApplicationUser.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
;0 1
public 
class 
ApplicationUser 
: 
IdentityUser +
{ 
} ï
Ç/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/TokenViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class 
TokenViewModel 
{ 
public 

string 
AccessToken 
{ 
get  #
;# $
set% (
;( )
}* +
public 

string 
RefreshToken 
{  
get! $
;$ %
set& )
;) *
}+ ,
} æ
ä/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/ResetPasswordViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class "
ResetPasswordViewModel #
{ 
[ 
Required 
] 
[ 
EmailAddress 
] 
public		 

string		 
Email		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
ErrorMessage #
=$ %
$str& d
,d e
MinimumLengthf s
=t u
$numv w
)w x
]x y
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
public 

string 
Password 
{ 
get  
;  !
set" %
;% &
}' (
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str &
)& '
]' (
[ 
Compare 
( 
$str 
, 
ErrorMessage %
=& '
$str( ^
)^ _
]_ `
public 

string 
ConfirmPassword !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 

string 
Code 
{ 
get 
; 
set !
;! "
}# $
} §
Ö/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/RegisterViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class 
RegisterViewModel 
{ 
[ 
Required 
] 
[ 
EmailAddress 
] 
[		 
Display		 
(		 
Name		 
=		 
$str		 
)		 
]		 
public

 

string

 
Email

 
{

 
get

 
;

 
set

 "
;

" #
}

$ %
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
ErrorMessage #
=$ %
$str& d
,d e
MinimumLengthf s
=t u
$numv w
)w x
]x y
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str 
) 
]  
public 

string 
Password 
{ 
get  
;  !
set" %
;% &
}' (
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
[ 
Display 
( 
Name 
= 
$str &
)& '
]' (
[ 
Compare 
( 
$str 
, 
ErrorMessage %
=& '
$str( ^
)^ _
]_ `
public 

string 
ConfirmPassword !
{" #
get$ '
;' (
set) ,
;, -
}. /
} „	
{/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Extensions/EmailSenderExtensions.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *

Extensions* 4
;4 5
public 
static 
class !
EmailSenderExtensions )
{		 
public

 

static

 
Task

 &
SendEmailConfirmationAsync

 1
(

1 2
this

2 6
IEmailSender

7 C
emailSender

D O
,

O P
string

Q W
email

X ]
,

] ^
string

_ e
link

f j
)

j k
{ 
return 
emailSender 
. 
SendEmailAsync )
() *
email* /
,/ 0
$str1 E
,E F
$"G I
$str	I Ö
{
Ö Ü
HtmlEncoder
Ü ë
.
ë í
Default
í ô
.
ô ö
Encode
ö †
(
† °
link
° •
)
• ¶
}
¶ ß
$str
ß ±
"
± ≤
)
≤ ≥
;
≥ ¥
} 
} £Ç
Ö/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Data/Migrations/AuthDbContextModelSnapshot.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Data* .
.. /

Migrations/ 9
;9 :
[		 
	DbContext		 

(		
 
typeof		 
(		 
AuthDbContext		 
)		  
)		  !
]		! "
public

 
partial

 
class

 &
AuthDbContextModelSnapshot

 /
:

0 1
ModelSnapshot

2 ?
{ 
	protected 
override 
void 

BuildModel &
(& '
ModelBuilder' 3
modelBuilder4 @
)@ A
{ 
modelBuilder 
. 
HasAnnotation 
( 
$str +
,+ ,
$str- 8
)8 9
. 
HasAnnotation 
( 
$str >
,> ?,
 SqlServerValueGenerationStrategy@ `
.` a
IdentityColumna o
)o p
;p q
modelBuilder 
. 
Entity 
( 
$str \
,\ ]
b^ _
=>` b
{ 	
b 
. 
Property 
< 
string 
> 
( 
$str #
)# $
;$ %
b 
. 
Property 
< 
string 
> 
( 
$str 1
)1 2
. 
IsConcurrencyToken #
(# $
)$ %
;% &
b 
. 
Property 
< 
string 
> 
( 
$str %
)% &
. 
HasAnnotation 
( 
$str *
,* +
$num, /
)/ 0
;0 1
b 
. 
Property 
< 
string 
> 
( 
$str /
)/ 0
. 
HasAnnotation 
( 
$str *
,* +
$num, /
)/ 0
;0 1
b 
. 
HasKey 
( 
$str 
) 
; 
b!! 
.!! 
HasIndex!! 
(!! 
$str!! '
)!!' (
."" 
HasDatabaseName""  
(""  !
$str""! 0
)""0 1
;""1 2
b$$ 
.$$ 
ToTable$$ 
($$ 
$str$$ #
)$$# $
;$$$ %
}%% 	
)%%	 

;%%
 
modelBuilder'' 
.'' 
Entity'' 
('' 
$str'' i
,''i j
b''k l
=>''m o
{(( 	
b)) 
.)) 
Property)) 
<)) 
int)) 
>)) 
()) 
$str))  
)))  !
.** 
ValueGeneratedOnAdd** $
(**$ %
)**% &
;**& '
b,, 
.,, 
Property,, 
<,, 
string,, 
>,, 
(,, 
$str,, *
),,* +
;,,+ ,
b.. 
... 
Property.. 
<.. 
string.. 
>.. 
(.. 
$str.. +
)..+ ,
;.., -
b00 
.00 
Property00 
<00 
string00 
>00 
(00 
$str00 '
)00' (
.11 

IsRequired11 
(11 
)11 
;11 
b33 
.33 
HasKey33 
(33 
$str33 
)33 
;33 
b55 
.55 
HasIndex55 
(55 
$str55 
)55  
;55  !
b77 
.77 
ToTable77 
(77 
$str77 (
)77( )
;77) *
}88 	
)88	 

;88
 
modelBuilder:: 
.:: 
Entity:: 
(:: 
$str:: i
,::i j
b::k l
=>::m o
{;; 	
b<< 
.<< 
Property<< 
<<< 
int<< 
><< 
(<< 
$str<<  
)<<  !
.== 
ValueGeneratedOnAdd== $
(==$ %
)==% &
;==& '
b?? 
.?? 
Property?? 
<?? 
string?? 
>?? 
(?? 
$str?? *
)??* +
;??+ ,
bAA 
.AA 
PropertyAA 
<AA 
stringAA 
>AA 
(AA 
$strAA +
)AA+ ,
;AA, -
bCC 
.CC 
PropertyCC 
<CC 
stringCC 
>CC 
(CC 
$strCC '
)CC' (
.DD 

IsRequiredDD 
(DD 
)DD 
;DD 
bFF 
.FF 
HasKeyFF 
(FF 
$strFF 
)FF 
;FF 
bHH 
.HH 
HasIndexHH 
(HH 
$strHH 
)HH  
;HH  !
bJJ 
.JJ 
ToTableJJ 
(JJ 
$strJJ (
)JJ( )
;JJ) *
}KK 	
)KK	 

;KK
 
modelBuilderMM 
.MM 
EntityMM 
(MM 
$strMM i
,MMi j
bMMk l
=>MMm o
{NN 	
bOO 
.OO 
PropertyOO 
<OO 
stringOO 
>OO 
(OO 
$strOO .
)OO. /
;OO/ 0
bQQ 
.QQ 
PropertyQQ 
<QQ 
stringQQ 
>QQ 
(QQ 
$strQQ ,
)QQ, -
;QQ- .
bSS 
.SS 
PropertySS 
<SS 
stringSS 
>SS 
(SS 
$strSS 4
)SS4 5
;SS5 6
bUU 
.UU 
PropertyUU 
<UU 
stringUU 
>UU 
(UU 
$strUU '
)UU' (
.VV 

IsRequiredVV 
(VV 
)VV 
;VV 
bXX 
.XX 
HasKeyXX 
(XX 
$strXX $
,XX$ %
$strXX& 3
)XX3 4
;XX4 5
bZZ 
.ZZ 
HasIndexZZ 
(ZZ 
$strZZ 
)ZZ  
;ZZ  !
b\\ 
.\\ 
ToTable\\ 
(\\ 
$str\\ (
)\\( )
;\\) *
}]] 	
)]]	 

;]]
 
modelBuilder__ 
.__ 
Entity__ 
(__ 
$str__ h
,__h i
b__j k
=>__l n
{`` 	
baa 
.aa 
Propertyaa 
<aa 
stringaa 
>aa 
(aa 
$straa '
)aa' (
;aa( )
bcc 
.cc 
Propertycc 
<cc 
stringcc 
>cc 
(cc 
$strcc '
)cc' (
;cc( )
bee 
.ee 
HasKeyee 
(ee 
$stree 
,ee 
$stree '
)ee' (
;ee( )
bgg 
.gg 
HasIndexgg 
(gg 
$strgg 
)gg  
;gg  !
bii 
.ii 
HasIndexii 
(ii 
$strii 
)ii  
;ii  !
bkk 
.kk 
ToTablekk 
(kk 
$strkk '
)kk' (
;kk( )
}ll 	
)ll	 

;ll
 
modelBuildernn 
.nn 
Entitynn 
(nn 
$strnn i
,nni j
bnnk l
=>nnm o
{oo 	
bpp 
.pp 
Propertypp 
<pp 
stringpp 
>pp 
(pp 
$strpp '
)pp' (
;pp( )
brr 
.rr 
Propertyrr 
<rr 
stringrr 
>rr 
(rr 
$strrr .
)rr. /
;rr/ 0
btt 
.tt 
Propertytt 
<tt 
stringtt 
>tt 
(tt 
$strtt %
)tt% &
;tt& '
bvv 
.vv 
Propertyvv 
<vv 
stringvv 
>vv 
(vv 
$strvv &
)vv& '
;vv' (
bxx 
.xx 
HasKeyxx 
(xx 
$strxx 
,xx 
$strxx .
,xx. /
$strxx0 6
)xx6 7
;xx7 8
bzz 
.zz 
ToTablezz 
(zz 
$strzz (
)zz( )
;zz) *
}{{ 	
){{	 

;{{
 
modelBuilder}} 
.}} 
Entity}} 
(}} 
$str}} D
,}}D E
b}}F G
=>}}H J
{~~ 	
b 
. 
Property 
< 
string 
> 
( 
$str #
)# $
;$ %
b
ÅÅ 
.
ÅÅ 
Property
ÅÅ 
<
ÅÅ 
int
ÅÅ 
>
ÅÅ 
(
ÅÅ 
$str
ÅÅ /
)
ÅÅ/ 0
;
ÅÅ0 1
b
ÉÉ 
.
ÉÉ 
Property
ÉÉ 
<
ÉÉ 
string
ÉÉ 
>
ÉÉ 
(
ÉÉ 
$str
ÉÉ 1
)
ÉÉ1 2
.
ÑÑ  
IsConcurrencyToken
ÑÑ #
(
ÑÑ# $
)
ÑÑ$ %
;
ÑÑ% &
b
ÜÜ 
.
ÜÜ 
Property
ÜÜ 
<
ÜÜ 
string
ÜÜ 
>
ÜÜ 
(
ÜÜ 
$str
ÜÜ &
)
ÜÜ& '
.
áá 
HasAnnotation
áá 
(
áá 
$str
áá *
,
áá* +
$num
áá, /
)
áá/ 0
;
áá0 1
b
ââ 
.
ââ 
Property
ââ 
<
ââ 
bool
ââ 
>
ââ 
(
ââ 
$str
ââ -
)
ââ- .
;
ââ. /
b
ãã 
.
ãã 
Property
ãã 
<
ãã 
bool
ãã 
>
ãã 
(
ãã 
$str
ãã -
)
ãã- .
;
ãã. /
b
çç 
.
çç 
Property
çç 
<
çç 
DateTimeOffset
çç %
?
çç% &
>
çç& '
(
çç' (
$str
çç( 4
)
çç4 5
;
çç5 6
b
èè 
.
èè 
Property
èè 
<
èè 
string
èè 
>
èè 
(
èè 
$str
èè 0
)
èè0 1
.
êê 
HasAnnotation
êê 
(
êê 
$str
êê *
,
êê* +
$num
êê, /
)
êê/ 0
;
êê0 1
b
íí 
.
íí 
Property
íí 
<
íí 
string
íí 
>
íí 
(
íí 
$str
íí 3
)
íí3 4
.
ìì 
HasAnnotation
ìì 
(
ìì 
$str
ìì *
,
ìì* +
$num
ìì, /
)
ìì/ 0
;
ìì0 1
b
ïï 
.
ïï 
Property
ïï 
<
ïï 
string
ïï 
>
ïï 
(
ïï 
$str
ïï -
)
ïï- .
;
ïï. /
b
óó 
.
óó 
Property
óó 
<
óó 
string
óó 
>
óó 
(
óó 
$str
óó ,
)
óó, -
;
óó- .
b
ôô 
.
ôô 
Property
ôô 
<
ôô 
bool
ôô 
>
ôô 
(
ôô 
$str
ôô 3
)
ôô3 4
;
ôô4 5
b
õõ 
.
õõ 
Property
õõ 
<
õõ 
string
õõ 
>
õõ 
(
õõ 
$str
õõ .
)
õõ. /
;
õõ/ 0
b
ùù 
.
ùù 
Property
ùù 
<
ùù 
bool
ùù 
>
ùù 
(
ùù 
$str
ùù /
)
ùù/ 0
;
ùù0 1
b
üü 
.
üü 
Property
üü 
<
üü 
string
üü 
>
üü 
(
üü 
$str
üü )
)
üü) *
.
†† 
HasAnnotation
†† 
(
†† 
$str
†† *
,
††* +
$num
††, /
)
††/ 0
;
††0 1
b
¢¢ 
.
¢¢ 
HasKey
¢¢ 
(
¢¢ 
$str
¢¢ 
)
¢¢ 
;
¢¢ 
b
§§ 
.
§§ 
HasIndex
§§ 
(
§§ 
$str
§§ (
)
§§( )
.
•• 
HasDatabaseName
••  
(
••  !
$str
••! -
)
••- .
;
••. /
b
ßß 
.
ßß 
HasIndex
ßß 
(
ßß 
$str
ßß +
)
ßß+ ,
.
®® 
IsUnique
®® 
(
®® 
)
®® 
.
©© 
HasDatabaseName
©©  
(
©©  !
$str
©©! 0
)
©©0 1
;
©©1 2
b
´´ 
.
´´ 
ToTable
´´ 
(
´´ 
$str
´´ #
)
´´# $
;
´´$ %
}
¨¨ 	
)
¨¨	 

;
¨¨
 
modelBuilder
ÆÆ 
.
ÆÆ 
Entity
ÆÆ 
(
ÆÆ 
$str
ÆÆ i
,
ÆÆi j
b
ÆÆk l
=>
ÆÆm o
{
ØØ 	
b
∞∞ 
.
∞∞ 
HasOne
∞∞ 
(
∞∞ 
$str
∞∞ U
)
∞∞U V
.
±± 
WithMany
±± 
(
±± 
$str
±± "
)
±±" #
.
≤≤ 
HasForeignKey
≤≤ 
(
≤≤ 
$str
≤≤ '
)
≤≤' (
.
≥≥ 
OnDelete
≥≥ 
(
≥≥ 
DeleteBehavior
≥≥ (
.
≥≥( )
Cascade
≥≥) 0
)
≥≥0 1
;
≥≥1 2
}
¥¥ 	
)
¥¥	 

;
¥¥
 
modelBuilder
∂∂ 
.
∂∂ 
Entity
∂∂ 
(
∂∂ 
$str
∂∂ i
,
∂∂i j
b
∂∂k l
=>
∂∂m o
{
∑∑ 	
b
∏∏ 
.
∏∏ 
HasOne
∏∏ 
(
∏∏ 
$str
∏∏ =
)
∏∏= >
.
ππ 
WithMany
ππ 
(
ππ 
$str
ππ "
)
ππ" #
.
∫∫ 
HasForeignKey
∫∫ 
(
∫∫ 
$str
∫∫ '
)
∫∫' (
.
ªª 
OnDelete
ªª 
(
ªª 
DeleteBehavior
ªª (
.
ªª( )
Cascade
ªª) 0
)
ªª0 1
;
ªª1 2
}
ºº 	
)
ºº	 

;
ºº
 
modelBuilder
ææ 
.
ææ 
Entity
ææ 
(
ææ 
$str
ææ i
,
ææi j
b
ææk l
=>
ææm o
{
øø 	
b
¿¿ 
.
¿¿ 
HasOne
¿¿ 
(
¿¿ 
$str
¿¿ =
)
¿¿= >
.
¡¡ 
WithMany
¡¡ 
(
¡¡ 
$str
¡¡ "
)
¡¡" #
.
¬¬ 
HasForeignKey
¬¬ 
(
¬¬ 
$str
¬¬ '
)
¬¬' (
.
√√ 
OnDelete
√√ 
(
√√ 
DeleteBehavior
√√ (
.
√√( )
Cascade
√√) 0
)
√√0 1
;
√√1 2
}
ƒƒ 	
)
ƒƒ	 

;
ƒƒ
 
modelBuilder
∆∆ 
.
∆∆ 
Entity
∆∆ 
(
∆∆ 
$str
∆∆ h
,
∆∆h i
b
∆∆j k
=>
∆∆l n
{
«« 	
b
»» 
.
»» 
HasOne
»» 
(
»» 
$str
»» U
)
»»U V
.
…… 
WithMany
…… 
(
…… 
$str
…… !
)
……! "
.
   
HasForeignKey
   
(
   
$str
   '
)
  ' (
.
ÀÀ 
OnDelete
ÀÀ 
(
ÀÀ 
DeleteBehavior
ÀÀ (
.
ÀÀ( )
Cascade
ÀÀ) 0
)
ÀÀ0 1
;
ÀÀ1 2
b
ÕÕ 
.
ÕÕ 
HasOne
ÕÕ 
(
ÕÕ 
$str
ÕÕ =
)
ÕÕ= >
.
ŒŒ 
WithMany
ŒŒ 
(
ŒŒ 
$str
ŒŒ !
)
ŒŒ! "
.
œœ 
HasForeignKey
œœ 
(
œœ 
$str
œœ '
)
œœ' (
.
–– 
OnDelete
–– 
(
–– 
DeleteBehavior
–– (
.
––( )
Cascade
––) 0
)
––0 1
;
––1 2
}
—— 	
)
——	 

;
——
 
}
““ 
}”” Ò
Å/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Authorization/ClaimsRequirementHandler.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Authorization* 7
;7 8
public 
class $
ClaimsRequirementHandler %
:& ' 
AuthorizationHandler( <
<< =
ClaimRequirement= M
>M N
{		 
	protected

 
override

 
Task

 "
HandleRequirementAsync

 2
(

2 3'
AuthorizationHandlerContext #
context$ +
,+ ,
ClaimRequirement 
requirement $
)$ %
{ 
var 
claim 
= 
context 
. 
User  
.  !
Claims! '
.' (
FirstOrDefault( 6
(6 7
c7 8
=>9 ;
c< =
.= >
Type> B
==C E
requirementF Q
.Q R
	ClaimNameR [
)[ \
;\ ]
if 

( 
claim 
!= 
null 
&& 
claim "
." #
Value# (
.( )
Contains) 1
(1 2
requirement2 =
.= >

ClaimValue> H
)H I
)I J
{ 	
context 
. 
Succeed 
( 
requirement '
)' (
;( )
} 	
return 
Task 
. 
CompletedTask !
;! "
} 
} ÿ

Ç/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/LoginViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class 
LoginViewModel 
{ 
[ 
Required 
] 
[ 
EmailAddress 
] 
public		 

string		 
Email		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
[ 
Required 
] 
[ 
DataType 
( 
DataType 
. 
Password 
)  
]  !
public 

string 
Password 
{ 
get  
;  !
set" %
;% &
}' (
[ 
Display 
( 
Name 
= 
$str "
)" #
]# $
public 

bool 

RememberMe 
{ 
get  
;  !
set" %
;% &
}' (
} Ì
ã/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/ForgotPasswordViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class #
ForgotPasswordViewModel $
{ 
[ 
Required 
] 
[ 
EmailAddress 
] 
public		 

string		 
Email		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
}

 Î
ä/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Models/AccountViewModels/ExternalLoginViewModel.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
.0 1
AccountViewModels1 B
;B C
public 
class "
ExternalLoginViewModel #
{ 
[ 
Required 
] 
[ 
EmailAddress 
] 
public		 

string		 
Email		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
}

 ¨±
é/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Data/Migrations/00000000000000_CreateIdentitySchema.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Data* .
.. /

Migrations/ 9
;9 :
public 
partial 
class  
CreateIdentitySchema )
:* +
	Migration, 5
{		 
	protected

 
override

 
void

 
Up

 
(

 
MigrationBuilder

 /
migrationBuilder

0 @
)

@ A
{ 
migrationBuilder 
. 
CreateTable $
($ %
name 
: 
$str 
,  
columns 
: 
table 
=> 
new !
{ 
Id 
= 
table 
. 
Column !
<! "
string" (
>( )
() *
nullable* 2
:2 3
false4 9
)9 :
,: ;
ConcurrencyStamp  
=! "
table# (
.( )
Column) /
</ 0
string0 6
>6 7
(7 8
nullable8 @
:@ A
trueB F
)F G
,G H
Name 
= 
table 
. 
Column #
<# $
string$ *
>* +
(+ ,
	maxLength, 5
:5 6
$num7 :
,: ;
nullable< D
:D E
trueF J
)J K
,K L
NormalizedName 
=  
table! &
.& '
Column' -
<- .
string. 4
>4 5
(5 6
	maxLength6 ?
:? @
$numA D
,D E
nullableF N
:N O
trueP T
)T U
,U V
} 
, 
constraints 
: 
table 
=> !
{ 
table 
. 

PrimaryKey  
(  !
$str! 1
,1 2
x3 4
=>5 7
x8 9
.9 :
Id: <
)< =
;= >
} 
) 
; 
migrationBuilder 
. 
CreateTable $
($ %
name 
: 
$str $
,$ %
columns 
: 
table 
=> 
new !
{ 
UserId 
= 
table 
. 
Column %
<% &
string& ,
>, -
(- .
nullable. 6
:6 7
false8 =
)= >
,> ?
LoginProvider 
= 
table  %
.% &
Column& ,
<, -
string- 3
>3 4
(4 5
nullable5 =
:= >
false? D
)D E
,E F
Name   
=   
table   
.   
Column   #
<  # $
string  $ *
>  * +
(  + ,
nullable  , 4
:  4 5
false  6 ;
)  ; <
,  < =
Value!! 
=!! 
table!! 
.!! 
Column!! $
<!!$ %
string!!% +
>!!+ ,
(!!, -
nullable!!- 5
:!!5 6
true!!7 ;
)!!; <
,!!< =
}"" 
,"" 
constraints## 
:## 
table## 
=>## !
{$$ 
table%% 
.%% 

PrimaryKey%%  
(%%  !
$str%%! 6
,%%6 7
x%%8 9
=>%%: <
new%%= @
{%%A B
x%%C D
.%%D E
UserId%%E K
,%%K L
x%%M N
.%%N O
LoginProvider%%O \
,%%\ ]
x%%^ _
.%%_ `
Name%%` d
}%%e f
)%%f g
;%%g h
}&& 
)&& 
;&& 
migrationBuilder(( 
.(( 
CreateTable(( $
((($ %
name)) 
:)) 
$str)) 
,))  
columns** 
:** 
table** 
=>** 
new** !
{++ 
Id,, 
=,, 
table,, 
.,, 
Column,, !
<,,! "
string,," (
>,,( )
(,,) *
nullable,,* 2
:,,2 3
false,,4 9
),,9 :
,,,: ;
AccessFailedCount-- !
=--" #
table--$ )
.--) *
Column--* 0
<--0 1
int--1 4
>--4 5
(--5 6
nullable--6 >
:--> ?
false--@ E
)--E F
,--F G
ConcurrencyStamp..  
=..! "
table..# (
...( )
Column..) /
<../ 0
string..0 6
>..6 7
(..7 8
nullable..8 @
:..@ A
true..B F
)..F G
,..G H
Email// 
=// 
table// 
.// 
Column// $
<//$ %
string//% +
>//+ ,
(//, -
	maxLength//- 6
://6 7
$num//8 ;
,//; <
nullable//= E
://E F
true//G K
)//K L
,//L M
EmailConfirmed00 
=00  
table00! &
.00& '
Column00' -
<00- .
bool00. 2
>002 3
(003 4
nullable004 <
:00< =
false00> C
)00C D
,00D E
LockoutEnabled11 
=11  
table11! &
.11& '
Column11' -
<11- .
bool11. 2
>112 3
(113 4
nullable114 <
:11< =
false11> C
)11C D
,11D E

LockoutEnd22 
=22 
table22 "
.22" #
Column22# )
<22) *
DateTimeOffset22* 8
>228 9
(229 :
nullable22: B
:22B C
true22D H
)22H I
,22I J
NormalizedEmail33 
=33  !
table33" '
.33' (
Column33( .
<33. /
string33/ 5
>335 6
(336 7
	maxLength337 @
:33@ A
$num33B E
,33E F
nullable33G O
:33O P
true33Q U
)33U V
,33V W
NormalizedUserName44 "
=44# $
table44% *
.44* +
Column44+ 1
<441 2
string442 8
>448 9
(449 :
	maxLength44: C
:44C D
$num44E H
,44H I
nullable44J R
:44R S
true44T X
)44X Y
,44Y Z
PasswordHash55 
=55 
table55 $
.55$ %
Column55% +
<55+ ,
string55, 2
>552 3
(553 4
nullable554 <
:55< =
true55> B
)55B C
,55C D
PhoneNumber66 
=66 
table66 #
.66# $
Column66$ *
<66* +
string66+ 1
>661 2
(662 3
nullable663 ;
:66; <
true66= A
)66A B
,66B C 
PhoneNumberConfirmed77 $
=77% &
table77' ,
.77, -
Column77- 3
<773 4
bool774 8
>778 9
(779 :
nullable77: B
:77B C
false77D I
)77I J
,77J K
SecurityStamp88 
=88 
table88  %
.88% &
Column88& ,
<88, -
string88- 3
>883 4
(884 5
nullable885 =
:88= >
true88? C
)88C D
,88D E
TwoFactorEnabled99  
=99! "
table99# (
.99( )
Column99) /
<99/ 0
bool990 4
>994 5
(995 6
nullable996 >
:99> ?
false99@ E
)99E F
,99F G
UserName:: 
=:: 
table::  
.::  !
Column::! '
<::' (
string::( .
>::. /
(::/ 0
	maxLength::0 9
:::9 :
$num::; >
,::> ?
nullable::@ H
:::H I
true::J N
)::N O
,::O P
};; 
,;; 
constraints<< 
:<< 
table<< 
=><< !
{== 
table>> 
.>> 

PrimaryKey>>  
(>>  !
$str>>! 1
,>>1 2
x>>3 4
=>>>5 7
x>>8 9
.>>9 :
Id>>: <
)>>< =
;>>= >
}?? 
)?? 
;?? 
migrationBuilderAA 
.AA 
CreateTableAA $
(AA$ %
nameBB 
:BB 
$strBB $
,BB$ %
columnsCC 
:CC 
tableCC 
=>CC 
newCC !
{DD 
IdEE 
=EE 
tableEE 
.EE 
ColumnEE !
<EE! "
intEE" %
>EE% &
(EE& '
nullableEE' /
:EE/ 0
falseEE1 6
)EE6 7
.FF 

AnnotationFF 
(FF  
$strFF  C
,FFC D,
 SqlServerValueGenerationStrategyFFE e
.FFe f
IdentityColumnFFf t
)FFt u
,FFu v
	ClaimTypeGG 
=GG 
tableGG !
.GG! "
ColumnGG" (
<GG( )
stringGG) /
>GG/ 0
(GG0 1
nullableGG1 9
:GG9 :
trueGG; ?
)GG? @
,GG@ A

ClaimValueHH 
=HH 
tableHH "
.HH" #
ColumnHH# )
<HH) *
stringHH* 0
>HH0 1
(HH1 2
nullableHH2 :
:HH: ;
trueHH< @
)HH@ A
,HHA B
RoleIdII 
=II 
tableII 
.II 
ColumnII %
<II% &
stringII& ,
>II, -
(II- .
nullableII. 6
:II6 7
falseII8 =
)II= >
,II> ?
}JJ 
,JJ 
constraintsKK 
:KK 
tableKK 
=>KK !
{LL 
tableMM 
.MM 

PrimaryKeyMM  
(MM  !
$strMM! 6
,MM6 7
xMM8 9
=>MM: <
xMM= >
.MM> ?
IdMM? A
)MMA B
;MMB C
tableNN 
.NN 

ForeignKeyNN  
(NN  !
nameOO 
:OO 
$strOO B
,OOB C
columnPP 
:PP 
xPP 
=>PP  
xPP! "
.PP" #
RoleIdPP# )
,PP) *
principalTableQQ "
:QQ" #
$strQQ$ 1
,QQ1 2
principalColumnRR #
:RR# $
$strRR% )
,RR) *
onDeleteSS 
:SS 
ReferentialActionSS /
.SS/ 0
CascadeSS0 7
)SS7 8
;SS8 9
}TT 
)TT 
;TT 
migrationBuilderVV 
.VV 
CreateTableVV $
(VV$ %
nameWW 
:WW 
$strWW $
,WW$ %
columnsXX 
:XX 
tableXX 
=>XX 
newXX !
{YY 
IdZZ 
=ZZ 
tableZZ 
.ZZ 
ColumnZZ !
<ZZ! "
intZZ" %
>ZZ% &
(ZZ& '
nullableZZ' /
:ZZ/ 0
falseZZ1 6
)ZZ6 7
.[[ 

Annotation[[ 
([[  
$str[[  C
,[[C D,
 SqlServerValueGenerationStrategy[[E e
.[[e f
IdentityColumn[[f t
)[[t u
,[[u v
	ClaimType\\ 
=\\ 
table\\ !
.\\! "
Column\\" (
<\\( )
string\\) /
>\\/ 0
(\\0 1
nullable\\1 9
:\\9 :
true\\; ?
)\\? @
,\\@ A

ClaimValue]] 
=]] 
table]] "
.]]" #
Column]]# )
<]]) *
string]]* 0
>]]0 1
(]]1 2
nullable]]2 :
:]]: ;
true]]< @
)]]@ A
,]]A B
UserId^^ 
=^^ 
table^^ 
.^^ 
Column^^ %
<^^% &
string^^& ,
>^^, -
(^^- .
nullable^^. 6
:^^6 7
false^^8 =
)^^= >
,^^> ?
}__ 
,__ 
constraints`` 
:`` 
table`` 
=>`` !
{aa 
tablebb 
.bb 

PrimaryKeybb  
(bb  !
$strbb! 6
,bb6 7
xbb8 9
=>bb: <
xbb= >
.bb> ?
Idbb? A
)bbA B
;bbB C
tablecc 
.cc 

ForeignKeycc  
(cc  !
namedd 
:dd 
$strdd B
,ddB C
columnee 
:ee 
xee 
=>ee  
xee! "
.ee" #
UserIdee# )
,ee) *
principalTableff "
:ff" #
$strff$ 1
,ff1 2
principalColumngg #
:gg# $
$strgg% )
,gg) *
onDeletehh 
:hh 
ReferentialActionhh /
.hh/ 0
Cascadehh0 7
)hh7 8
;hh8 9
}ii 
)ii 
;ii 
migrationBuilderkk 
.kk 
CreateTablekk $
(kk$ %
namell 
:ll 
$strll $
,ll$ %
columnsmm 
:mm 
tablemm 
=>mm 
newmm !
{nn 
LoginProvideroo 
=oo 
tableoo  %
.oo% &
Columnoo& ,
<oo, -
stringoo- 3
>oo3 4
(oo4 5
nullableoo5 =
:oo= >
falseoo? D
)ooD E
,ooE F
ProviderKeypp 
=pp 
tablepp #
.pp# $
Columnpp$ *
<pp* +
stringpp+ 1
>pp1 2
(pp2 3
nullablepp3 ;
:pp; <
falsepp= B
)ppB C
,ppC D
ProviderDisplayNameqq #
=qq$ %
tableqq& +
.qq+ ,
Columnqq, 2
<qq2 3
stringqq3 9
>qq9 :
(qq: ;
nullableqq; C
:qqC D
trueqqE I
)qqI J
,qqJ K
UserIdrr 
=rr 
tablerr 
.rr 
Columnrr %
<rr% &
stringrr& ,
>rr, -
(rr- .
nullablerr. 6
:rr6 7
falserr8 =
)rr= >
,rr> ?
}ss 
,ss 
constraintstt 
:tt 
tablett 
=>tt !
{uu 
tablevv 
.vv 

PrimaryKeyvv  
(vv  !
$strvv! 6
,vv6 7
xvv8 9
=>vv: <
newvv= @
{vvA B
xvvC D
.vvD E
LoginProvidervvE R
,vvR S
xvvT U
.vvU V
ProviderKeyvvV a
}vvb c
)vvc d
;vvd e
tableww 
.ww 

ForeignKeyww  
(ww  !
namexx 
:xx 
$strxx B
,xxB C
columnyy 
:yy 
xyy 
=>yy  
xyy! "
.yy" #
UserIdyy# )
,yy) *
principalTablezz "
:zz" #
$strzz$ 1
,zz1 2
principalColumn{{ #
:{{# $
$str{{% )
,{{) *
onDelete|| 
:|| 
ReferentialAction|| /
.||/ 0
Cascade||0 7
)||7 8
;||8 9
}}} 
)}} 
;}} 
migrationBuilder 
. 
CreateTable $
($ %
name
ÄÄ 
:
ÄÄ 
$str
ÄÄ #
,
ÄÄ# $
columns
ÅÅ 
:
ÅÅ 
table
ÅÅ 
=>
ÅÅ 
new
ÅÅ !
{
ÇÇ 
UserId
ÉÉ 
=
ÉÉ 
table
ÉÉ 
.
ÉÉ 
Column
ÉÉ %
<
ÉÉ% &
string
ÉÉ& ,
>
ÉÉ, -
(
ÉÉ- .
nullable
ÉÉ. 6
:
ÉÉ6 7
false
ÉÉ8 =
)
ÉÉ= >
,
ÉÉ> ?
RoleId
ÑÑ 
=
ÑÑ 
table
ÑÑ 
.
ÑÑ 
Column
ÑÑ %
<
ÑÑ% &
string
ÑÑ& ,
>
ÑÑ, -
(
ÑÑ- .
nullable
ÑÑ. 6
:
ÑÑ6 7
false
ÑÑ8 =
)
ÑÑ= >
,
ÑÑ> ?
}
ÖÖ 
,
ÖÖ 
constraints
ÜÜ 
:
ÜÜ 
table
ÜÜ 
=>
ÜÜ !
{
áá 
table
àà 
.
àà 

PrimaryKey
àà  
(
àà  !
$str
àà! 5
,
àà5 6
x
àà7 8
=>
àà9 ;
new
àà< ?
{
àà@ A
x
ààB C
.
ààC D
UserId
ààD J
,
ààJ K
x
ààL M
.
ààM N
RoleId
ààN T
}
ààU V
)
ààV W
;
ààW X
table
ââ 
.
ââ 

ForeignKey
ââ  
(
ââ  !
name
ää 
:
ää 
$str
ää A
,
ääA B
column
ãã 
:
ãã 
x
ãã 
=>
ãã  
x
ãã! "
.
ãã" #
RoleId
ãã# )
,
ãã) *
principalTable
åå "
:
åå" #
$str
åå$ 1
,
åå1 2
principalColumn
çç #
:
çç# $
$str
çç% )
,
çç) *
onDelete
éé 
:
éé 
ReferentialAction
éé /
.
éé/ 0
Cascade
éé0 7
)
éé7 8
;
éé8 9
table
èè 
.
èè 

ForeignKey
èè  
(
èè  !
name
êê 
:
êê 
$str
êê A
,
êêA B
column
ëë 
:
ëë 
x
ëë 
=>
ëë  
x
ëë! "
.
ëë" #
UserId
ëë# )
,
ëë) *
principalTable
íí "
:
íí" #
$str
íí$ 1
,
íí1 2
principalColumn
ìì #
:
ìì# $
$str
ìì% )
,
ìì) *
onDelete
îî 
:
îî 
ReferentialAction
îî /
.
îî/ 0
Cascade
îî0 7
)
îî7 8
;
îî8 9
}
ïï 
)
ïï 
;
ïï 
migrationBuilder
óó 
.
óó 
CreateIndex
óó $
(
óó$ %
name
òò 
:
òò 
$str
òò !
,
òò! "
table
ôô 
:
ôô 
$str
ôô  
,
ôô  !
column
öö 
:
öö 
$str
öö $
)
öö$ %
;
öö% &
migrationBuilder
úú 
.
úú 
CreateIndex
úú $
(
úú$ %
name
ùù 
:
ùù 
$str
ùù .
,
ùù. /
table
ûû 
:
ûû 
$str
ûû %
,
ûû% &
column
üü 
:
üü 
$str
üü 
)
üü 
;
üü 
migrationBuilder
°° 
.
°° 
CreateIndex
°° $
(
°°$ %
name
¢¢ 
:
¢¢ 
$str
¢¢ .
,
¢¢. /
table
££ 
:
££ 
$str
££ %
,
££% &
column
§§ 
:
§§ 
$str
§§ 
)
§§ 
;
§§ 
migrationBuilder
¶¶ 
.
¶¶ 
CreateIndex
¶¶ $
(
¶¶$ %
name
ßß 
:
ßß 
$str
ßß .
,
ßß. /
table
®® 
:
®® 
$str
®® %
,
®®% &
column
©© 
:
©© 
$str
©© 
)
©© 
;
©© 
migrationBuilder
´´ 
.
´´ 
CreateIndex
´´ $
(
´´$ %
name
¨¨ 
:
¨¨ 
$str
¨¨ -
,
¨¨- .
table
≠≠ 
:
≠≠ 
$str
≠≠ $
,
≠≠$ %
column
ÆÆ 
:
ÆÆ 
$str
ÆÆ 
)
ÆÆ 
;
ÆÆ 
migrationBuilder
∞∞ 
.
∞∞ 
CreateIndex
∞∞ $
(
∞∞$ %
name
±± 
:
±± 
$str
±± -
,
±±- .
table
≤≤ 
:
≤≤ 
$str
≤≤ $
,
≤≤$ %
column
≥≥ 
:
≥≥ 
$str
≥≥ 
)
≥≥ 
;
≥≥ 
migrationBuilder
µµ 
.
µµ 
CreateIndex
µµ $
(
µµ$ %
name
∂∂ 
:
∂∂ 
$str
∂∂ 
,
∂∂ 
table
∑∑ 
:
∑∑ 
$str
∑∑  
,
∑∑  !
column
∏∏ 
:
∏∏ 
$str
∏∏ %
)
∏∏% &
;
∏∏& '
migrationBuilder
∫∫ 
.
∫∫ 
CreateIndex
∫∫ $
(
∫∫$ %
name
ªª 
:
ªª 
$str
ªª !
,
ªª! "
table
ºº 
:
ºº 
$str
ºº  
,
ºº  !
column
ΩΩ 
:
ΩΩ 
$str
ΩΩ (
,
ΩΩ( )
unique
ææ 
:
ææ 
true
ææ 
)
ææ 
;
ææ 
}
øø 
	protected
¡¡ 
override
¡¡ 
void
¡¡ 
Down
¡¡  
(
¡¡  !
MigrationBuilder
¡¡! 1
migrationBuilder
¡¡2 B
)
¡¡B C
{
¬¬ 
migrationBuilder
√√ 
.
√√ 
	DropTable
√√ "
(
√√" #
name
ƒƒ 
:
ƒƒ 
$str
ƒƒ $
)
ƒƒ$ %
;
ƒƒ% &
migrationBuilder
∆∆ 
.
∆∆ 
	DropTable
∆∆ "
(
∆∆" #
name
«« 
:
«« 
$str
«« $
)
««$ %
;
««% &
migrationBuilder
…… 
.
…… 
	DropTable
…… "
(
……" #
name
   
:
   
$str
   $
)
  $ %
;
  % &
migrationBuilder
ÃÃ 
.
ÃÃ 
	DropTable
ÃÃ "
(
ÃÃ" #
name
ÕÕ 
:
ÕÕ 
$str
ÕÕ #
)
ÕÕ# $
;
ÕÕ$ %
migrationBuilder
œœ 
.
œœ 
	DropTable
œœ "
(
œœ" #
name
–– 
:
–– 
$str
–– $
)
––$ %
;
––% &
migrationBuilder
““ 
.
““ 
	DropTable
““ "
(
““" #
name
”” 
:
”” 
$str
”” 
)
””  
;
””  !
migrationBuilder
’’ 
.
’’ 
	DropTable
’’ "
(
’’" #
name
÷÷ 
:
÷÷ 
$str
÷÷ 
)
÷÷  
;
÷÷  !
}
◊◊ 
}ÿÿ ˚
m/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Data/AuthDbContext.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Data* .
;. /
public 
class 
AuthDbContext 
: 
IdentityDbContext .
<. /
ApplicationUser/ >
>> ?
{		 
public

 

AuthDbContext

 
(

 
DbContextOptions

 )
<

) *
AuthDbContext

* 7
>

7 8
options

9 @
)

@ A
: 	
base
 
( 
options 
) 
{ 
} 
public 

DbSet 
< 
RefreshToken 
> 
RefreshTokens ,
{- .
get/ 2
;2 3
set4 7
;7 8
}9 :
} †
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Authorization/Roles.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Authorization* 7
;7 8
public 
static 
class 
Roles 
{ 
public 

const 
string 
Admin 
= 
$str  '
;' (
public 

const 
string 
User 
= 
$str %
;% &
} ¶
y/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Authorization/JwtIssuerOptions.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Models* 0
;0 1
public 
class 
JwtIssuerOptions 
{		 
public 
string	 
Issuer 
{ 
get 
; 
set !
;! "
}# $
public 
string	 
Subject 
{ 
get 
; 
set "
;" #
}$ %
public 
string	 
Audience 
{ 
get 
; 
set  #
;# $
}% &
public 
DateTime	 

Expiration 
=> 
IssuedAt  (
.( )
Add) ,
(, -
ValidFor- 5
)5 6
;6 7
public!! 
DateTime!!	 
	NotBefore!! 
=>!! 
DateTime!! '
.!!' (
UtcNow!!( .
;!!. /
public&& 
DateTime&&	 
IssuedAt&& 
=>&& 
DateTime&& &
.&&& '
UtcNow&&' -
;&&- .
public++ 
TimeSpan++	 
ValidFor++ 
{++ 
get++  
;++  !
set++" %
;++% &
}++' (
=++) *
TimeSpan+++ 3
.++3 4
FromMinutes++4 ?
(++? @
$num++@ C
)++C D
;++D E
public00 
Func00	 
<00 
Task00 
<00 
string00 
>00 
>00 
JtiGenerator00 (
=>00) +
(11 
)11 
=>11 	
Task11
 
.11 

FromResult11 
(11 
Guid11 
.11 
NewGuid11 &
(11& '
)11' (
.11( )
ToString11) 1
(111 2
)112 3
)113 4
;114 5
public66 
SigningCredentials66	 
SigningCredentials66 .
{66/ 0
get661 4
;664 5
set666 9
;669 :
}66; <
}77 Ü	
y/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.Identity/Authorization/ClaimRequirement.cs
	namespace 	
DDD
 
. 
Infra 
. 
CrossCutting  
.  !
Identity! )
.) *
Authorization* 7
;7 8
public 
class 
ClaimRequirement 
: %
IAuthorizationRequirement  9
{ 
public 

ClaimRequirement 
( 
string "
	claimName# ,
,, -
string. 4

claimValue5 ?
)? @
{ 
	ClaimName		 
=		 
	claimName		 
;		 

ClaimValue

 
=

 

claimValue

 
;

  
} 
public 

string 
	ClaimName 
{ 
get !
;! "
set# &
;& '
}( )
public 

string 

ClaimValue 
{ 
get "
;" #
set$ '
;' (
}) *
} 