∑0
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/SwaggerExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
SwaggerExtension $
{ 
public 

static 
IServiceCollection $ 
AddCustomizedSwagger% 9
(9 :
this: >
IServiceCollection? Q
servicesR Z
,Z [
IWebHostEnvironment\ o
envp s
)s t
{ 
if		 

(		 
env		 
.		 
IsDevelopment		 
(		 
)		 
)		  
{

 	
services 
. 
AddSwaggerGen "
(" #
c# $
=>% '
{ 
c 
. 

SwaggerDoc 
( 
$str !
,! "
new# &
OpenApiInfo' 2
{ 
Version 
= 
$str "
," #
Title 
= 
$str 5
,5 6
Description 
=  !
string" (
.( )
Empty) .
,. /
Contact 
= 
new !
OpenApiContact" 0
{1 2
Name3 7
=8 9
$str: G
,G H
EmailI N
=O P
$strQ k
,k l
Urlm p
=q r
news v
Uriw z
(z {
$str	{ ñ
)
ñ ó
}
ò ô
,
ô ö
License 
= 
new !
OpenApiLicense" 0
(0 1
)1 2
{3 4
Name5 9
=: ;
$str< A
,A B
UrlC F
=G H
newI L
UriM P
(P Q
$str	Q è
)
è ê
}
ë í
,
í ì
} 
) 
; 
c 
. 

SwaggerDoc 
( 
$str !
,! "
new# &
OpenApiInfo' 2
{ 
Version 
= 
$str "
," #
Title 
= 
$str 5
,5 6
Description 
=  !
string" (
.( )
Empty) .
,. /
Contact 
= 
new !
OpenApiContact" 0
{1 2
Name3 7
=8 9
$str: G
,G H
EmailI N
=O P
$strQ k
,k l
Urlm p
=q r
news v
Uriw z
(z {
$str	{ ñ
)
ñ ó
}
ò ô
,
ô ö
License 
= 
new !
OpenApiLicense" 0
(0 1
)1 2
{3 4
Name5 9
=: ;
$str< A
,A B
UrlC F
=G H
newI L
UriM P
(P Q
$str	Q è
)
è ê
}
ë í
,
í ì
} 
) 
; 
c 
. !
AddSecurityDefinition '
(' (
$str( 0
,0 1
new2 5!
OpenApiSecurityScheme6 K
{ 
Description   
=    !
$str	  " Ä
,
  Ä Å
Name!! 
=!! 
$str!! *
,!!* +
In"" 
="" 
ParameterLocation"" *
.""* +
Header""+ 1
,""1 2
Type## 
=## 
SecuritySchemeType## -
.##- .
ApiKey##. 4
,##4 5
Scheme$$ 
=$$ 
$str$$ %
,$$% &
}%% 
)%% 
;%% 
c'' 
.'' "
AddSecurityRequirement'' (
(''( )
new'') ,&
OpenApiSecurityRequirement''- G
{(( 
{)) 
new** !
OpenApiSecurityScheme** 1
{++ 
	Reference,, %
=,,& '
new,,( +
OpenApiReference,,, <
{-- 
Type..  $
=..% &
ReferenceType..' 4
...4 5
SecurityScheme..5 C
,..C D
Id//  "
=//# $
$str//% -
,//- .
}00 
,00 
Scheme11 "
=11# $
$str11% -
,11- .
Name22  
=22! "
$str22# +
,22+ ,
In33 
=33  
ParameterLocation33! 2
.332 3
Header333 9
,339 :
}44 
,44 
new55 
List55  
<55  !
string55! '
>55' (
(55( )
)55) *
}88 
,88 
}99 
)99 
;99 
}== 
)== 
;== 
}>> 	
return@@ 
services@@ 
;@@ 
}AA 
publicCC 

staticCC 
IApplicationBuilderCC % 
UseCustomizedSwaggerCC& :
(CC: ;
thisCC; ?
IApplicationBuilderCC@ S
appCCT W
,CCW X
IWebHostEnvironmentCCY l
envCCm p
)CCp q
{DD 
ifEE 

(EE 
envEE 
.EE 
IsDevelopmentEE 
(EE 
)EE 
)EE  
{FF 	
appHH 
.HH 

UseSwaggerHH 
(HH 
)HH 
;HH 
appLL 
.LL 
UseSwaggerUILL 
(LL 
cLL 
=>LL !
{MM 
cNN 
.NN 
SwaggerEndpointNN !
(NN! "
$strNN" <
,NN< =
$strNN> `
)NN` a
;NNa b
cOO 
.OO 
SwaggerEndpointOO !
(OO! "
$strOO" <
,OO< =
$strOO> `
)OO` a
;OOa b
}^^ 
)^^ 
;^^ 
}__ 	
returnaa 
appaa 
;aa 
}bb 
}cc û
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/SignalRExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
SignalRExtension $
{ 
public 

static 
IServiceCollection $ 
AddCustomizedSignalR% 9
(9 :
this: >
IServiceCollection? Q
servicesR Z
)Z [
{ 
services 
. 

AddSignalR 
( 
options #
=>$ &
{ 	
options		 
.		 !
ClientTimeoutInterval		 )
=		* +
TimeSpan		, 4
.		4 5
FromMinutes		5 @
(		@ A
$num		A C
)		C D
;		D E
options

 
.

 
KeepAliveInterval

 %
=

& '
TimeSpan

( 0
.

0 1
FromMinutes

1 <
(

< =
$num

= ?
)

? @
;

@ A
} 	
)	 

;
 
return 
services 
; 
} 
public 

static 
IApplicationBuilder % 
UseCustomizedSignalR& :
(: ;
this; ?
IApplicationBuilder@ S
appT W
)W X
{ 
return 
app 
; 
} 
} ¡
n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/QuartzExtensions.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
QuartzExtensions $
{		 
public

 

static

 
IServiceCollection

 $
AddCustomizedQuartz

% 8
(

8 9
this

9 =
IServiceCollection

> P
services

Q Y
,

Y Z
IConfiguration

[ i
configuration

j w
)

w x
{ 
services 
. 
	AddQuartz 
( 
q 
=> 
{ 	
var 
myTz 
= 
$str .
;. /
var 
tz 
= 
TimeZoneInfo !
.! ""
FindSystemTimeZoneById" 8
(8 9
myTz9 =
)= >
;> ?
var 
jobKey 
= 
new 
JobKey #
(# $
nameof$ *
(* +!
NotifyInactiveUserJob+ @
)@ A
)A B
;B C
q 
. 
AddJob 
< !
NotifyInactiveUserJob *
>* +
(+ ,
opts, 0
=>1 3
opts4 8
.8 9
WithIdentity9 E
(E F
jobKeyF L
)L M
)M N
;N O
q 
. 

AddTrigger 
( 
opts 
=>  
opts! %
. 
ForJob 
( 
jobKey 
) 
. 
WithIdentity 
( 
$"  
{  !
nameof! '
(' (!
NotifyInactiveUserJob( =
)= >
}> ?
$str? G
"G H
)H I
. 
WithCronSchedule !
(! "
$str" D
,D E
xF G
=>H J
xK L
.L M

InTimeZoneM W
(W X
tzX Z
)Z [
)[ \
)\ ]
;] ^
} 	
)	 

;
 
services!! 
.!! 
AddQuartzServer!!  
(!!  !
options!!! (
=>!!) +
{"" 	
options$$ 
.$$ !
WaitForJobsToComplete$$ )
=$$* +
true$$, 0
;$$0 1
}%% 	
)%%	 

;%%
 
return'' 
services'' 
;'' 
}(( 
public** 

static** 
IApplicationBuilder** %
UseCustomizedQuartz**& 9
(**9 :
this**: >
IApplicationBuilder**? R
app**S V
)**V W
{++ 
return,, 
app,, 
;,, 
}-- 
}.. ±
k/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/HttpExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
HttpExtension !
{ 
public		 

static		 
IServiceCollection		 $
AddCustomizedHttp		% 6
(		6 7
this		7 ;
IServiceCollection		< N
services		O W
,		W X
IConfiguration		Y g
configuration		h u
)		u v
{

 
var 
url 
= 
configuration 
.  
GetValue  (
<( )
string) /
>/ 0
(0 1
$str1 B
)B C
;C D
if 

( 
! 
string 
. 
IsNullOrEmpty !
(! "
url" %
)% &
)& '
{ 	
services 
. 
AddHttpClient 
( 
$str $
,$ %
c& '
=>( *
{ 
c 
. 
BaseAddress !
=" #
new$ '
Uri( +
(+ ,
url, /
)/ 0
;0 1
} 
) 
. '
AddTransientHttpErrorPolicy ,
(, -
p- .
=>/ 1
p2 3
.3 4
WaitAndRetryAsync4 E
(E F
$numF G
,G H
_I J
=>K M
TimeSpanN V
.V W
FromMillisecondsW g
(g h
$numh k
)k l
)l m
)m n
. 
AddTypedClient 
(  
c  !
=>" $
Refit% *
.* +
RestService+ 6
.6 7
For7 :
<: ;

IFooClient; E
>E F
(F G
cG H
)H I
)I J
;J K
} 	
return 
services 
; 
} 
} á
r/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/HealthCheckExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public		 
static		 
class		  
HealthCheckExtension		 (
{

 
public 

static 
IServiceCollection $$
AddCustomizedHealthCheck% =
(= >
this> B
IServiceCollectionC U
servicesV ^
,^ _
IConfiguration` n
configurationo |
,| } 
IWebHostEnvironment	~ ë
env
í ï
)
ï ñ
{ 
if 

( 
env 
. 
IsProduction 
( 
) 
|| !
env" %
.% &
	IsStaging& /
(/ 0
)0 1
)1 2
{ 	
services 
. 
AddHealthChecks $
($ %
)% &
. 
AddSqlServer 
( 
configuration +
.+ ,
GetConnectionString, ?
(? @
$str@ S
)S T
)T U
. 
AddDbContextCheck "
<" # 
ApplicationDbContext# 7
>7 8
(8 9
)9 :
;: ;
services 
. 
AddHealthChecksUI &
(& '
opt' *
=>+ -
{ 
opt 
. &
SetEvaluationTimeInSeconds .
(. /
$num/ 1
)1 2
;2 3
} 
) 
. 
AddInMemoryStorage !
(! "
)" #
;# $
} 	
return 
services 
; 
} 
public 

static 
void $
UseCustomizedHealthCheck /
(/ 0!
IEndpointRouteBuilder0 E
	endpointsF O
,O P
IWebHostEnvironmentQ d
enve h
)h i
{ 
if 

( 
env 
. 
IsProduction 
( 
) 
|| !
env" %
.% &
	IsStaging& /
(/ 0
)0 1
)1 2
{ 	
	endpoints 
. 
MapHealthChecks %
(% &
$str& +
,+ ,
new- 0
HealthCheckOptions1 C
{   
	Predicate!! 
=!! 
_!! 
=>!!  
true!!! %
,!!% &
ResponseWriter"" 
=""  
UIResponseWriter""! 1
.""1 2&
WriteHealthCheckUIResponse""2 L
,""L M
}## 
)## 
;## 
	endpoints%% 
.%% 
MapHealthChecksUI%% '
(%%' (
setup%%( -
=>%%. 0
{&& 
setup'' 
.'' 
UIPath'' 
='' 
$str'' '
;''' (
setup(( 
.(( 
ApiPath(( 
=(( 
$str((  *
;((* +
})) 
))) 
;)) 
}** 	
}++ 
},, Ö

n/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/HashingExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
HashingExtension $
{ 
public 

static 
IServiceCollection $
AddCustomizedHash% 6
(6 7
this7 ;
IServiceCollection< N
servicesO W
,W X
IConfigurationY g
configurationh u
)u v
{ 
services		 
.		 
	Configure		 
<		 
HashingOptions		 )
>		) *
(		* +
configuration		+ 8
.		8 9

GetSection		9 C
(		C D
HashingOptions		D R
.		R S
Hashing		S Z
)		Z [
)		[ \
;		\ ]
services

 
.

 
	AddScoped

 
<

 
IPasswordHasher

 *
,

* +
PasswordHasher

, :
>

: ;
(

; <
)

< =
;

= >
return 
services 
; 
} 
} Æ
t/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/ErrorHandlingExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class "
ErrorHandlingExtension *
{ 
public 

static 
IApplicationBuilder %&
UseCustomizedErrorHandling& @
(@ A
thisA E
IApplicationBuilderF Y
appZ ]
)] ^
{ 
app 
. %
UseDeveloperExceptionPage %
(% &
)& '
;' (
return		 
app		 
;		 
}

 
} î
o/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/DatabaseExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
DatabaseExtension %
{		 
public

 

static

 
IServiceCollection

 $!
AddCustomizedDatabase

% :
(

: ;
this

; ?
IServiceCollection

@ R
services

S [
,

[ \
IConfiguration

] k
configuration

l y
,

y z 
IWebHostEnvironment	

{ é
env


è í
)


í ì
{ 
services 
. 
AddDbContext 
< 
AuthDbContext +
>+ ,
(, -
options- 4
=>5 7
{ 	
options 
. 
UseSqlServer  
(  !
configuration! .
.. /
GetConnectionString/ B
(B C
$strC V
)V W
)W X
;X Y
if 
( 
! 
env 
. 
IsProduction !
(! "
)" #
)# $
{ 
options 
.  
EnableDetailedErrors ,
(, -
)- .
;. /
options 
. &
EnableSensitiveDataLogging 2
(2 3
)3 4
;4 5
} 
} 	
)	 

;
 
services 
. 
AddDbContext 
<  
ApplicationDbContext 2
>2 3
(3 4
options4 ;
=>< >
{ 	
options   
.   
UseSqlServer    
(    !
configuration  ! .
.  . /
GetConnectionString  / B
(  B C
$str  C V
)  V W
)  W X
;  X Y
if## 
(## 
!## 
env## 
.## 
IsProduction## !
(##! "
)##" #
)### $
{$$ 
options%% 
.%%  
EnableDetailedErrors%% ,
(%%, -
)%%- .
;%%. /
options&& 
.&& &
EnableSensitiveDataLogging&& 2
(&&2 3
)&&3 4
;&&4 5
}'' 
}(( 	
)((	 

;((
 
services** 
.** 
AddDbContext** 
<**  
EventStoreSqlContext** 2
>**2 3
(**3 4
options**4 ;
=>**< >
{++ 	
options,, 
.,, 
UseSqlServer,,  
(,,  !
configuration,,! .
.,,. /
GetConnectionString,,/ B
(,,B C
$str,,C V
),,V W
),,W X
;,,X Y
if// 
(// 
!// 
env// 
.// 
IsProduction// !
(//! "
)//" #
)//# $
{00 
options11 
.11  
EnableDetailedErrors11 ,
(11, -
)11- .
;11. /
options22 
.22 &
EnableSensitiveDataLogging22 2
(222 3
)223 4
;224 5
}33 
}44 	
)44	 

;44
 
return66 
services66 
;66 
}77 
}88 Ò>
k/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/StartupExtensions/AuthExtension.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
StartupExtensions ,
;, -
public 
static 
class 
AuthExtension !
{ 
public 

static 
IServiceCollection $
AddCustomizedAuth% 6
(6 7
this7 ;
IServiceCollection< N
servicesO W
,W X
IConfigurationY g
configurationh u
)u v
{ 
var 
	secretKey 
= 
configuration %
.% &
GetValue& .
<. /
string/ 5
>5 6
(6 7
$str7 B
)B C
;C D
if 

( 
string 
. 
IsNullOrEmpty  
(  !
	secretKey! *
)* +
)+ ,
{ 	
return 
services 
; 
} 	
var 

signingKey 
= 
new  
SymmetricSecurityKey 1
(1 2
Encoding2 :
.: ;
ASCII; @
.@ A
GetBytesA I
(I J
	secretKeyJ S
)S T
)T U
;U V
services 
. 
AddIdentity 
< 
ApplicationUser ,
,, -
IdentityRole. :
>: ;
(; <
)< =
. 
AddRoles 
< 
IdentityRole "
>" #
(# $
)$ %
. $
AddEntityFrameworkStores %
<% &
AuthDbContext& 3
>3 4
(4 5
)5 6
. $
AddDefaultTokenProviders %
(% &
)& '
;' (
var  
jwtAppSettingOptions  
=! "
configuration# 0
.0 1

GetSection1 ;
(; <
nameof< B
(B C
JwtIssuerOptionsC S
)S T
)T U
;U V
services!! 
.!! 
	Configure!! 
<!! 
JwtIssuerOptions!! +
>!!+ ,
(!!, -
options!!- 4
=>!!5 7
{"" 	
options## 
.## 
Issuer## 
=##  
jwtAppSettingOptions## 1
[##1 2
nameof##2 8
(##8 9
JwtIssuerOptions##9 I
.##I J
Issuer##J P
)##P Q
]##Q R
;##R S
options$$ 
.$$ 
Audience$$ 
=$$  
jwtAppSettingOptions$$ 3
[$$3 4
nameof$$4 :
($$: ;
JwtIssuerOptions$$; K
.$$K L
Audience$$L T
)$$T U
]$$U V
;$$V W
options%% 
.%% 
SigningCredentials%% &
=%%' (
new%%) ,
SigningCredentials%%- ?
(%%? @

signingKey%%@ J
,%%J K
SecurityAlgorithms%%L ^
.%%^ _

HmacSha256%%_ i
)%%i j
;%%j k
}&& 	
)&&	 

;&&
 
var(( %
tokenValidationParameters(( %
=((& '
new((( +%
TokenValidationParameters((, E
{)) 	
ValidateIssuer** 
=** 
true** !
,**! "
ValidIssuer++ 
=++  
jwtAppSettingOptions++ .
[++. /
nameof++/ 5
(++5 6
JwtIssuerOptions++6 F
.++F G
Issuer++G M
)++M N
]++N O
,++O P
ValidateAudience-- 
=-- 
true-- #
,--# $
ValidAudience.. 
=..  
jwtAppSettingOptions.. 0
[..0 1
nameof..1 7
(..7 8
JwtIssuerOptions..8 H
...H I
Audience..I Q
)..Q R
]..R S
,..S T$
ValidateIssuerSigningKey00 $
=00% &
true00' +
,00+ ,
IssuerSigningKey11 
=11 

signingKey11 )
,11) *!
RequireExpirationTime33 !
=33" #
false33$ )
,33) *
ValidateLifetime44 
=44 
true44 #
,44# $
	ClockSkew55 
=55 
TimeSpan55  
.55  !
Zero55! %
,55% &
}66 	
;66	 

services88 
.88 
AddAuthentication88 "
(88" #
options88# *
=>88+ -
{99 	
options:: 
.:: %
DefaultAuthenticateScheme:: -
=::. /
JwtBearerDefaults::0 A
.::A B 
AuthenticationScheme::B V
;::V W
options;; 
.;; "
DefaultChallengeScheme;; *
=;;+ ,
JwtBearerDefaults;;- >
.;;> ? 
AuthenticationScheme;;? S
;;;S T
}<< 	
)<<	 

.<<
 
AddJwtBearer<< 
(<< 
configureOptions<< (
=><<) +
{== 	
configureOptions>> 
.>> 
ClaimsIssuer>> )
=>>* + 
jwtAppSettingOptions>>, @
[>>@ A
nameof>>A G
(>>G H
JwtIssuerOptions>>H X
.>>X Y
Issuer>>Y _
)>>_ `
]>>` a
;>>a b
configureOptions?? 
.?? %
TokenValidationParameters?? 6
=??7 8%
tokenValidationParameters??9 R
;??R S
configureOptions@@ 
.@@ 
	SaveToken@@ &
=@@' (
true@@) -
;@@- .
}AA 	
)AA	 

;AA
 
servicesCC 
.CC 
AddAuthorizationCC !
(CC! "
optionsCC" )
=>CC* ,
{DD 	
varEE 
policy1EE 
=EE 
newEE &
AuthorizationPolicyBuilderEE 8
(EE8 9
)EE9 :
.FF $
RequireAuthenticatedUserFF )
(FF) *
)FF* +
.GG 
RequireRoleGG 
(GG 
$strGG $
)GG$ %
.HH 
AddRequirementsHH  
(HH  !
newHH! $
ClaimRequirementHH% 5
(HH5 6
$strHH6 G
,HHG H
$strHHI P
)HHP Q
)HHQ R
.II 
BuildII 
(II 
)II 
;II 
varJJ 
policy2JJ 
=JJ 
newJJ &
AuthorizationPolicyBuilderJJ 8
(JJ8 9
)JJ9 :
.KK $
RequireAuthenticatedUserKK )
(KK) *
)KK* +
.LL 
RequireRoleLL 
(LL 
$strLL $
)LL$ %
.MM 
AddRequirementsMM  
(MM  !
newMM! $
ClaimRequirementMM% 5
(MM5 6
$strMM6 H
,MMH I
$strMMJ R
)MMR S
)MMS T
.NN 
BuildNN 
(NN 
)NN 
;NN 
optionsOO 
.OO 
	AddPolicyOO 
(OO 
$strOO 4
,OO4 5
policy1OO6 =
)OO= >
;OO> ?
optionsPP 
.PP 
	AddPolicyPP 
(PP 
$strPP 5
,PP5 6
policy2PP7 >
)PP> ?
;PP? @
}QQ 	
)QQ	 

;QQ
 
returnSS 
servicesSS 
;SS 
}TT 
publicVV 

staticVV 
IApplicationBuilderVV %
UseCustomizedAuthVV& 7
(VV7 8
thisVV8 <
IApplicationBuilderVV= P
appVVQ T
)VVT U
{WW 
appXX 
.XX 
UseAuthenticationXX 
(XX 
)XX 
;XX  
appYY 
.YY 
UseAuthorizationYY 
(YY 
)YY 
;YY 
return[[ 
app[[ 
;[[ 
}\\ 
}]] ñ9
S/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder 
. 
Services 
. !
AddCustomizedDatabase &
(& '
builder' .
.. /
Configuration/ <
,< =
builder> E
.E F
EnvironmentF Q
)Q R
;R S
builder 
. 
Services 
. 
AddCustomizedAuth "
(" #
builder# *
.* +
Configuration+ 8
)8 9
;9 :
builder 
. 
Services 
. 
AddCustomizedHttp "
(" #
builder# *
.* +
Configuration+ 8
)8 9
;9 :
builder 
. 
Services 
. 
AddAutoMapperSetup #
(# $
)$ %
;% &
builder   
.   
Services   
.   

AddMediatR   
(   
cfg   
=>    "
{!! 
cfg"" 
."" (
RegisterServicesFromAssembly"" $
(""$ %
Assembly""% -
.""- . 
GetExecutingAssembly"". B
(""B C
)""C D
)""D E
;""E F
}## 
)## 
;## 
builder&& 
.&& 
Services&& 
.&& 
AddCustomizedHash&& "
(&&" #
builder&&# *
.&&* +
Configuration&&+ 8
)&&8 9
;&&9 :
builder)) 
.)) 
Services)) 
.))  
AddCustomizedSignalR)) %
())% &
)))& '
;))' (
builder,, 
.,, 
Services,, 
.,, 
AddCustomizedQuartz,, $
(,,$ %
builder,,% ,
.,,, -
Configuration,,- :
),,: ;
;,,; <$
NativeInjectorBootStrapper// 
.// 
RegisterServices// +
(//+ ,
builder//, 3
.//3 4
Services//4 <
)//< =
;//= >
builder11 
.11 
Services11 
.11 
AddControllers11 
(11  
)11  !
.22 
AddJsonOptions22 
(22 
x22 
=>22 
{33 
x44 	
.44	 
!
JsonSerializerOptions44
 
.44  "
DefaultIgnoreCondition44  6
=447 8
JsonIgnoreCondition449 L
.44L M
WhenWritingNull44M \
;44\ ]
}77 
)77 
;77 
builder99 
.99 
Services99 
.99 
AddApiVersioning99 !
(99! "
opt99" %
=>99& (
{:: 
opt;; 
.;; 
DefaultApiVersion;; 
=;; 
new;; 
	Microsoft;;  )
.;;) *

AspNetCore;;* 4
.;;4 5
Mvc;;5 8
.;;8 9

ApiVersion;;9 C
(;;C D
$num;;D E
,;;E F
$num;;G H
);;H I
;;;I J
opt<< 
.<< /
#AssumeDefaultVersionWhenUnspecified<< +
=<<, -
true<<. 2
;<<2 3
opt== 
.== 
ReportApiVersions== 
=== 
true==  
;==  !
opt>> 
.>> 
ApiVersionReader>> 
=>> 
ApiVersionReader>> +
.>>+ ,
Combine>>, 3
(>>3 4
new?? &
UrlSegmentApiVersionReader?? &
(??& '
)??' (
,??( )
new@@ "
HeaderApiVersionReader@@ "
(@@" #
$str@@# 2
)@@2 3
,@@3 4
newAA %
MediaTypeApiVersionReaderAA %
(AA% &
$strAA& 5
)AA5 6
)AA6 7
;AA7 8
}BB 
)BB 
;BB 
builderEE 
.EE 
ServicesEE 
.EE #
AddVersionedApiExplorerEE (
(EE( )
setupEE) .
=>EE/ 1
{FF 
setupGG 	
.GG	 

GroupNameFormatGG
 
=GG 
$strGG $
;GG$ %
setupHH 	
.HH	 
%
SubstituteApiVersionInUrlHH
 #
=HH$ %
trueHH& *
;HH* +
}II 
)II 
;II 
builderKK 
.KK 
ServicesKK 
.KK #
AddEndpointsApiExplorerKK (
(KK( )
)KK) *
;KK* +
builderNN 
.NN 
ServicesNN 
.NN  
AddCustomizedSwaggerNN %
(NN% &
builderNN& -
.NN- .
EnvironmentNN. 9
)NN9 :
;NN: ;
builderQQ 
.QQ 
ServicesQQ 
.QQ $
AddCustomizedHealthCheckQQ )
(QQ) *
builderQQ* 1
.QQ1 2
ConfigurationQQ2 ?
,QQ? @
builderQQA H
.QQH I
EnvironmentQQI T
)QQT U
;QQU V
varSS 
appSS 
=SS 	
builderSS
 
.SS 
BuildSS 
(SS 
)SS 
;SS 
ifYY 
(YY 
appYY 
.YY 
EnvironmentYY 
.YY 
IsDevelopmentYY !
(YY! "
)YY" #
)YY# $
{ZZ 
app\\ 
.\\ &
UseCustomizedErrorHandling\\ "
(\\" #
)\\# $
;\\$ %
}]] 
app__ 
.__ 

UseRouting__ 
(__ 
)__ 
;__ 
appbb 
.bb 
UseCorsbb 
(bb 
xbb 
=>bb 
xbb 
.cc 
AllowAnyOrigincc 
(cc 
)cc 
.dd 
AllowAnyMethoddd 
(dd 
)dd 
.ee 
AllowAnyHeaderee 
(ee 
)ee 
)ee 
;ee 
apphh 
.hh 
UseCustomizedAuthhh 
(hh 
)hh 
;hh 
appkk 
.kk  
UseCustomizedSignalRkk 
(kk 
)kk 
;kk 
appnn 
.nn 
UseCustomizedQuartznn 
(nn 
)nn 
;nn 
appqq 
.qq 
MapControllersqq 
(qq 
)qq 
;qq 
apptt 
.tt 
MapHubtt 

<tt
 
NotificationHubtt 
>tt 
(tt 
$"tt 
$strtt "
{tt" #
	HubRoutestt# ,
.tt, -
Notificationtt- 9
}tt9 :
"tt: ;
)tt; <
;tt< =
HealthCheckExtensionww 
.ww $
UseCustomizedHealthCheckww -
(ww- .
appww. 1
,ww1 2
builderww3 :
.ww: ;
Environmentww; F
)wwF G
;wwG H
appzz 
.zz  
UseCustomizedSwaggerzz 
(zz 
builderzz  
.zz  !
Environmentzz! ,
)zz, -
;zz- .
app}} 
.}} 
Run}} 
(}} 
)}} 	
;}}	 
Ãñ
l/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Controllers/v2/AccountController.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
Controllers &
.& '
V2' )
;) *
[ 
	Authorize 

]
 
[ 

ApiVersion 
( 
$str 
) 
] 
public 
class 
AccountController 
:  
ApiController! .
{ 
private 
readonly 
UserManager  
<  !
ApplicationUser! 0
>0 1
_userManager2 >
;> ?
private 
readonly 
SignInManager "
<" #
ApplicationUser# 2
>2 3
_signInManager4 B
;B C
private 
readonly 
RoleManager  
<  !
IdentityRole! -
>- .
_roleManager/ ;
;; <
private 
readonly 
AuthDbContext "

_dbContext# -
;- .
private 
readonly 
IUser 
_user  
;  !
private 
readonly 
IJwtFactory  
_jwtFactory! ,
;, -
private 
readonly 
ILogger 
_logger $
;$ %
public   

AccountController   
(   
UserManager!! 
<!! 
ApplicationUser!! #
>!!# $
userManager!!% 0
,!!0 1
SignInManager"" 
<"" 
ApplicationUser"" %
>""% &
signInManager""' 4
,""4 5
RoleManager## 
<## 
IdentityRole##  
>##  !
roleManager##" -
,##- .
AuthDbContext$$ 
	dbContext$$ 
,$$  
IUser%% 
user%% 
,%% 
IJwtFactory&& 

jwtFactory&& 
,&& 
ILoggerFactory'' 
loggerFactory'' $
,''$ % 
INotificationHandler(( 
<(( 
DomainNotification(( /
>((/ 0
notifications((1 >
,((> ?
IMediatorHandler)) 
mediator)) !
)))! "
:** 	
base**
 
(** 
notifications** 
,** 
mediator** &
)**& '
{++ 
_userManager,, 
=,, 
userManager,, "
;,," #
_signInManager-- 
=-- 
signInManager-- &
;--& '
_roleManager.. 
=.. 
roleManager.. "
;.." #

_dbContext// 
=// 
	dbContext// 
;// 
_user00 
=00 
user00 
;00 
_jwtFactory11 
=11 

jwtFactory11  
;11  !
_logger22 
=22 
loggerFactory22 
.22  
CreateLogger22  ,
<22, -
AccountController22- >
>22> ?
(22? @
)22@ A
;22A B
}33 
[55 
HttpPost55 
]55 
[66 
AllowAnonymous66 
]66 
[77 
Route77 

(77
 
$str77 
)77 
]77 
public88 

async88 
Task88 
<88 
IActionResult88 #
>88# $
Login88% *
(88* +
[88+ ,
FromBody88, 4
]884 5
LoginViewModel886 D
model88E J
)88J K
{99 
if:: 

(:: 
!:: 

ModelState:: 
.:: 
IsValid:: 
)::  
{;; 	"
NotifyModelStateErrors<< "
(<<" #
)<<# $
;<<$ %
return== 
Response== 
(== 
)== 
;== 
}>> 	
varAA 
signInResultAA 
=AA 
awaitAA  
_signInManagerAA! /
.AA/ 0
PasswordSignInAsyncAA0 C
(AAC D
modelAAD I
.AAI J
EmailAAJ O
,AAO P
modelAAQ V
.AAV W
PasswordAAW _
,AA_ `
falseAAa f
,AAf g
trueAAh l
)AAl m
;AAm n
ifBB 

(BB 
!BB 
signInResultBB 
.BB 
	SucceededBB #
)BB# $
{CC 	
NotifyErrorDD 
(DD 
signInResultDD $
.DD$ %
ToStringDD% -
(DD- .
)DD. /
,DD/ 0
$strDD1 @
)DD@ A
;DDA B
returnEE 
ResponseEE 
(EE 
)EE 
;EE 
}FF 	
varII 
appUserII 
=II 
awaitII 
_userManagerII (
.II( )
FindByEmailAsyncII) 9
(II9 :
modelII: ?
.II? @
EmailII@ E
)IIE F
;IIF G
ifJJ 

(JJ 
appUserJJ 
isJJ 
nullJJ 
)JJ 
{KK 	
returnLL 
ResponseLL 
(LL 
)LL 
;LL 
}MM 	
_loggerQQ 
.QQ 
LogInformationQQ 
(QQ 
$numQQ  
,QQ  !
$strQQ" 3
)QQ3 4
;QQ4 5
returnRR 
ResponseRR 
(RR 
awaitRR 
GenerateTokenRR +
(RR+ ,
appUserRR, 3
)RR3 4
)RR4 5
;RR5 6
}SS 
[UU 
HttpPostUU 
]UU 
[VV 
AllowAnonymousVV 
]VV 
[WW 
RouteWW 

(WW
 
$strWW 
)WW 
]WW 
publicXX 

asyncXX 
TaskXX 
<XX 
IActionResultXX #
>XX# $
RegisterXX% -
(XX- .
RegisterViewModelXX. ?
modelXX@ E
)XXE F
{YY 
ifZZ 

(ZZ 
!ZZ 

ModelStateZZ 
.ZZ 
IsValidZZ 
)ZZ  
{[[ 	"
NotifyModelStateErrors\\ "
(\\" #
)\\# $
;\\$ %
return]] 
Response]] 
(]] 
)]] 
;]] 
}^^ 	
varaa 
appUseraa 
=aa 
newaa 
ApplicationUseraa )
{aa* +
UserNameaa, 4
=aa5 6
modelaa7 <
.aa< =
Emailaa= B
,aaB C
EmailaaD I
=aaJ K
modelaaL Q
.aaQ R
EmailaaR W
}aaX Y
;aaY Z
varbb 
identityResultbb 
=bb 
awaitbb "
_userManagerbb# /
.bb/ 0
CreateAsyncbb0 ;
(bb; <
appUserbb< C
,bbC D
modelbbE J
.bbJ K
PasswordbbK S
)bbS T
;bbT U
ifcc 

(cc 
!cc 
identityResultcc 
.cc 
	Succeededcc %
)cc% &
{dd 	
AddIdentityErrorsee 
(ee 
identityResultee ,
)ee, -
;ee- .
returnff 
Responseff 
(ff 
)ff 
;ff 
}gg 	
identityResultjj 
=jj 
awaitjj 
_userManagerjj +
.jj+ ,
AddToRoleAsyncjj, :
(jj: ;
appUserjj; B
,jjB C
$strjjD K
)jjK L
;jjL M
ifkk 

(kk 
!kk 
identityResultkk 
.kk 
	Succeededkk %
)kk% &
{ll 	
AddIdentityErrorsmm 
(mm 
identityResultmm ,
)mm, -
;mm- .
returnnn 
Responsenn 
(nn 
)nn 
;nn 
}oo 	
varrr 

userClaimsrr 
=rr 
newrr 
Listrr !
<rr! "
Claimrr" '
>rr' (
{ss 	
newtt 
Claimtt 
(tt 
$strtt '
,tt' (
$strtt) 0
)tt0 1
,tt1 2
newuu 
Claimuu 
(uu 
$struu (
,uu( )
$struu* 2
)uu2 3
,uu3 4
}vv 	
;vv	 

awaitww 
_userManagerww 
.ww 
AddClaimsAsyncww )
(ww) *
appUserww* 1
,ww1 2

userClaimsww3 =
)ww= >
;ww> ?
_logger|| 
.|| 
LogInformation|| 
(|| 
$num||  
,||  !
$str||" M
)||M N
;||N O
return}} 
Response}} 
(}} 
)}} 
;}} 
}~~ 
[
ÄÄ 
HttpPost
ÄÄ 
]
ÄÄ 
[
ÅÅ 
AllowAnonymous
ÅÅ 
]
ÅÅ 
[
ÇÇ 
Route
ÇÇ 

(
ÇÇ
 
$str
ÇÇ 
)
ÇÇ 
]
ÇÇ 
public
ÉÉ 

async
ÉÉ 
Task
ÉÉ 
<
ÉÉ 
IActionResult
ÉÉ #
>
ÉÉ# $
Refresh
ÉÉ% ,
(
ÉÉ, -
TokenViewModel
ÉÉ- ;
model
ÉÉ< A
)
ÉÉA B
{
ÑÑ 
if
ÖÖ 

(
ÖÖ 
!
ÖÖ 

ModelState
ÖÖ 
.
ÖÖ 
IsValid
ÖÖ 
)
ÖÖ  
{
ÜÜ 	$
NotifyModelStateErrors
áá "
(
áá" #
)
áá# $
;
áá$ %
return
àà 
Response
àà 
(
àà 
)
àà 
;
àà 
}
ââ 	
var
åå !
refreshTokenCurrent
åå 
=
åå  !

_dbContext
åå" ,
.
åå, -
RefreshTokens
åå- :
.
åå: ;
SingleOrDefault
åå; J
(
ååJ K
x
çç 
=>
çç 
x
çç 
.
çç 
Token
çç 
==
çç 
model
çç !
.
çç! "
RefreshToken
çç" .
&&
çç/ 1
!
çç2 3
x
çç3 4
.
çç4 5
Used
çç5 9
&&
çç: <
!
çç= >
x
çç> ?
.
çç? @
Invalidated
çç@ K
)
ççK L
;
ççL M
if
éé 

(
éé !
refreshTokenCurrent
éé 
is
éé  "
null
éé# '
)
éé' (
{
èè 	
NotifyError
êê 
(
êê 
$str
êê &
,
êê& '
$str
êê( F
)
êêF G
;
êêG H
return
ëë 
Response
ëë 
(
ëë 
)
ëë 
;
ëë 
}
íí 	
if
îî 

(
îî !
refreshTokenCurrent
îî 
.
îî  

ExpiryDate
îî  *
<
îî+ ,
DateTime
îî- 5
.
îî5 6
UtcNow
îî6 <
)
îî< =
{
ïï 	!
refreshTokenCurrent
óó 
.
óó  
Invalidated
óó  +
=
óó, -
true
óó. 2
;
óó2 3
await
òò 

_dbContext
òò 
.
òò 
SaveChangesAsync
òò -
(
òò- .
)
òò. /
;
òò/ 0
NotifyError
ôô 
(
ôô 
$str
ôô &
,
ôô& '
$str
ôô( ?
)
ôô? @
;
ôô@ A
return
öö 
Response
öö 
(
öö 
)
öö 
;
öö 
}
õõ 	
var
ûû 
appUser
ûû 
=
ûû 
await
ûû 
_userManager
ûû (
.
ûû( )
FindByIdAsync
ûû) 6
(
ûû6 7!
refreshTokenCurrent
ûû7 J
.
ûûJ K
UserId
ûûK Q
)
ûûQ R
;
ûûR S
if
üü 

(
üü 
appUser
üü 
is
üü 
null
üü 
)
üü 
{
†† 	
NotifyError
°° 
(
°° 
$str
°° 
,
°° 
$str
°°  5
)
°°5 6
;
°°6 7
return
¢¢ 
Response
¢¢ 
(
¢¢ 
)
¢¢ 
;
¢¢ 
}
££ 	!
refreshTokenCurrent
™™ 
.
™™ 
Used
™™  
=
™™! "
true
™™# '
;
™™' (
await
´´ 

_dbContext
´´ 
.
´´ 
SaveChangesAsync
´´ )
(
´´) *
)
´´* +
;
´´+ ,
return
≠≠ 
Response
≠≠ 
(
≠≠ 
await
≠≠ 
GenerateToken
≠≠ +
(
≠≠+ ,
appUser
≠≠, 3
)
≠≠3 4
)
≠≠4 5
;
≠≠5 6
}
ÆÆ 
[
∞∞ 
HttpGet
∞∞ 
]
∞∞ 
[
±± 
Route
±± 

(
±±
 
$str
±± 
)
±± 
]
±± 
public
≤≤ 

IActionResult
≤≤ 

GetCurrent
≤≤ #
(
≤≤# $
)
≤≤$ %
{
≥≥ 
return
¥¥ 
Response
¥¥ 
(
¥¥ 
new
¥¥ 
{
µµ 	
IsAuthenticated
∂∂ 
=
∂∂ 
_user
∂∂ #
.
∂∂# $
IsAuthenticated
∂∂$ 3
(
∂∂3 4
)
∂∂4 5
,
∂∂5 6
ClaimsIdentity
∑∑ 
=
∑∑ 
_user
∑∑ "
.
∑∑" #
GetClaimsIdentity
∑∑# 4
(
∑∑4 5
)
∑∑5 6
.
∑∑6 7
Select
∑∑7 =
(
∑∑= >
x
∑∑> ?
=>
∑∑@ B
new
∑∑C F
{
∑∑G H
x
∑∑I J
.
∑∑J K
Type
∑∑K O
,
∑∑O P
x
∑∑Q R
.
∑∑R S
Value
∑∑S X
}
∑∑Y Z
)
∑∑Z [
,
∑∑[ \
}
∏∏ 	
)
∏∏	 

;
∏∏
 
}
ππ 
private
ªª 
async
ªª 
Task
ªª 
<
ªª 
TokenViewModel
ªª %
>
ªª% &
GenerateToken
ªª' 4
(
ªª4 5
ApplicationUser
ªª5 D
appUser
ªªE L
)
ªªL M
{
ºº 
if
ΩΩ 

(
ΩΩ 
appUser
ΩΩ 
is
ΩΩ 
null
ΩΩ 
||
ΩΩ 
string
ΩΩ %
.
ΩΩ% &
IsNullOrEmpty
ΩΩ& 3
(
ΩΩ3 4
appUser
ΩΩ4 ;
.
ΩΩ; <
Email
ΩΩ< A
)
ΩΩA B
)
ΩΩB C
{
ææ 	
return
øø 
new
øø 
TokenViewModel
øø %
(
øø% &
)
øø& '
;
øø' (
}
¿¿ 	
var
√√ 
claimsIdentity
√√ 
=
√√ 
new
√√  
ClaimsIdentity
√√! /
(
√√/ 0
)
√√0 1
;
√√1 2
claimsIdentity
ƒƒ 
.
ƒƒ 
AddClaim
ƒƒ 
(
ƒƒ  
new
ƒƒ  #
Claim
ƒƒ$ )
(
ƒƒ) *%
JwtRegisteredClaimNames
ƒƒ* A
.
ƒƒA B
Email
ƒƒB G
,
ƒƒG H
appUser
ƒƒI P
.
ƒƒP Q
Email
ƒƒQ V
)
ƒƒV W
)
ƒƒW X
;
ƒƒX Y
claimsIdentity
≈≈ 
.
≈≈ 
AddClaim
≈≈ 
(
≈≈  
new
≈≈  #
Claim
≈≈$ )
(
≈≈) *

ClaimTypes
≈≈* 4
.
≈≈4 5
NameIdentifier
≈≈5 C
,
≈≈C D
appUser
≈≈E L
.
≈≈L M
Id
≈≈M O
)
≈≈O P
)
≈≈P Q
;
≈≈Q R
var
»» 

userClaims
»» 
=
»» 
await
»» 
_userManager
»» +
.
»»+ ,
GetClaimsAsync
»», :
(
»»: ;
appUser
»»; B
)
»»B C
;
»»C D
claimsIdentity
…… 
.
…… 
	AddClaims
……  
(
……  !

userClaims
……! +
)
……+ ,
;
……, -
var
ÃÃ 
	userRoles
ÃÃ 
=
ÃÃ 
await
ÃÃ 
_userManager
ÃÃ *
.
ÃÃ* +
GetRolesAsync
ÃÃ+ 8
(
ÃÃ8 9
appUser
ÃÃ9 @
)
ÃÃ@ A
;
ÃÃA B
claimsIdentity
ÕÕ 
.
ÕÕ 
	AddClaims
ÕÕ  
(
ÕÕ  !
	userRoles
ÕÕ! *
.
ÕÕ* +
Select
ÕÕ+ 1
(
ÕÕ1 2
role
ÕÕ2 6
=>
ÕÕ7 9
new
ÕÕ: =
Claim
ÕÕ> C
(
ÕÕC D
ClaimsIdentity
ÕÕD R
.
ÕÕR S"
DefaultRoleClaimType
ÕÕS g
,
ÕÕg h
role
ÕÕi m
)
ÕÕm n
)
ÕÕn o
)
ÕÕo p
;
ÕÕp q
foreach
““ 
(
““ 
var
““ 
userRole
““ 
in
““  
	userRoles
““! *
)
““* +
{
”” 	
var
‘‘ 
role
‘‘ 
=
‘‘ 
await
‘‘ 
_roleManager
‘‘ )
.
‘‘) *
FindByNameAsync
‘‘* 9
(
‘‘9 :
userRole
‘‘: B
)
‘‘B C
;
‘‘C D
if
’’ 
(
’’ 
role
’’ 
is
’’ 
not
’’ 
null
’’  
)
’’  !
{
÷÷ 
var
◊◊ 

roleClaims
◊◊ 
=
◊◊  
await
◊◊! &
_roleManager
◊◊' 3
.
◊◊3 4
GetClaimsAsync
◊◊4 B
(
◊◊B C
role
◊◊C G
)
◊◊G H
;
◊◊H I
claimsIdentity
ÿÿ 
.
ÿÿ 
	AddClaims
ÿÿ (
(
ÿÿ( )

roleClaims
ÿÿ) 3
)
ÿÿ3 4
;
ÿÿ4 5
}
ŸŸ 
}
⁄⁄ 	
var
›› 
jwtToken
›› 
=
›› 
await
›› 
_jwtFactory
›› (
.
››( )
GenerateJwtToken
››) 9
(
››9 :
claimsIdentity
››: H
)
››H I
;
››I J
var
‡‡ 
refreshToken
‡‡ 
=
‡‡ 
new
‡‡ 
RefreshToken
‡‡ +
{
·· 	
Token
‚‚ 
=
‚‚ 
Guid
‚‚ 
.
‚‚ 
NewGuid
‚‚  
(
‚‚  !
)
‚‚! "
.
‚‚" #
ToString
‚‚# +
(
‚‚+ ,
$str
‚‚, /
)
‚‚/ 0
,
‚‚0 1
UserId
„„ 
=
„„ 
appUser
„„ 
.
„„ 
Id
„„ 
,
„„  
CreationDate
‰‰ 
=
‰‰ 
DateTime
‰‰ #
.
‰‰# $
UtcNow
‰‰$ *
,
‰‰* +

ExpiryDate
ÂÂ 
=
ÂÂ 
DateTime
ÂÂ !
.
ÂÂ! "
UtcNow
ÂÂ" (
.
ÂÂ( )

AddMinutes
ÂÂ) 3
(
ÂÂ3 4
$num
ÂÂ4 6
)
ÂÂ6 7
,
ÂÂ7 8
JwtId
ÊÊ 
=
ÊÊ 
jwtToken
ÊÊ 
.
ÊÊ 
JwtId
ÊÊ "
,
ÊÊ" #
}
ÁÁ 	
;
ÁÁ	 

await
ËË 

_dbContext
ËË 
.
ËË 
RefreshTokens
ËË &
.
ËË& '
AddAsync
ËË' /
(
ËË/ 0
refreshToken
ËË0 <
)
ËË< =
;
ËË= >
await
ÈÈ 

_dbContext
ÈÈ 
.
ÈÈ 
SaveChangesAsync
ÈÈ )
(
ÈÈ) *
)
ÈÈ* +
;
ÈÈ+ ,
return
ÎÎ 
new
ÎÎ 
TokenViewModel
ÎÎ !
{
ÏÏ 	
AccessToken
ÌÌ 
=
ÌÌ 
jwtToken
ÌÌ "
.
ÌÌ" #
AccessToken
ÌÌ# .
,
ÌÌ. /
RefreshToken
ÓÓ 
=
ÓÓ 
refreshToken
ÓÓ '
.
ÓÓ' (
Token
ÓÓ( -
,
ÓÓ- .
}
ÔÔ 	
;
ÔÔ	 

}
 
}ÒÒ ª7
m/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Controllers/v1/CustomerController.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
Controllers &
.& '
V1' )
;) *
[ 
	Authorize 

]
 
[ 

ApiVersion 
( 
$str 
) 
] 
public 
class 
CustomerController 
:  !
ApiController" /
{ 
private 
readonly 
ICustomerAppService (
_customerAppService) <
;< =
public 

CustomerController 
( 
ICustomerAppService 
customerAppService .
,. / 
INotificationHandler 
< 
DomainNotification /
>/ 0
notifications1 >
,> ?
IMediatorHandler 
mediator !
)! "
: 	
base
 
( 
notifications 
, 
mediator &
)& '
{ 
_customerAppService 
= 
customerAppService 0
;0 1
} 
[ 
HttpGet 
] 
[ 
AllowAnonymous 
] 
[ 
Route 

(
 
$str  
)  !
]! "
public   

IActionResult   
Get   
(   
)   
{!! 
return"" 
Response"" 
("" 
_customerAppService"" +
.""+ ,
GetAll"", 2
(""2 3
)""3 4
)""4 5
;""5 6
}## 
[%% 
HttpGet%% 
]%% 
[&& 
AllowAnonymous&& 
]&& 
['' 
Route'' 

(''
 
$str'' *
)''* +
]''+ ,
public(( 

IActionResult(( 
Get(( 
((( 
Guid(( !
id((" $
)(($ %
{)) 
var** 
customerViewModel** 
=** 
_customerAppService**  3
.**3 4
GetById**4 ;
(**; <
id**< >
)**> ?
;**? @
return,, 
Response,, 
(,, 
customerViewModel,, )
),,) *
;,,* +
}-- 
[// 
HttpPost// 
]// 
[00 
	Authorize00 
(00 
Policy00 
=00 
$str00 .
,00. /
Roles000 5
=006 7
Roles008 =
.00= >
Admin00> C
)00C D
]00D E
[11 
Route11 

(11
 
$str11  
)11  !
]11! "
public22 

IActionResult22 
Post22 
(22 
[22 
FromBody22 '
]22' (
CustomerViewModel22) :
customerViewModel22; L
)22L M
{33 
if44 

(44 
!44 

ModelState44 
.44 
IsValid44 
)44  
{55 	"
NotifyModelStateErrors66 "
(66" #
)66# $
;66$ %
return77 
Response77 
(77 
customerViewModel77 -
)77- .
;77. /
}88 	
_customerAppService:: 
.:: 
Register:: $
(::$ %
customerViewModel::% 6
)::6 7
;::7 8
return<< 
Response<< 
(<< 
customerViewModel<< )
)<<) *
;<<* +
}== 
[?? 
HttpPut?? 
]?? 
[@@ 
	Authorize@@ 
(@@ 
Policy@@ 
=@@ 
$str@@ .
,@@. /
Roles@@0 5
=@@6 7
Roles@@8 =
.@@= >
Admin@@> C
)@@C D
]@@D E
[AA 
RouteAA 

(AA
 
$strAA  
)AA  !
]AA! "
publicBB 

IActionResultBB 
PutBB 
(BB 
[BB 
FromBodyBB &
]BB& '
CustomerViewModelBB( 9
customerViewModelBB: K
)BBK L
{CC 
ifDD 

(DD 
!DD 

ModelStateDD 
.DD 
IsValidDD 
)DD  
{EE 	"
NotifyModelStateErrorsFF "
(FF" #
)FF# $
;FF$ %
returnGG 
ResponseGG 
(GG 
customerViewModelGG -
)GG- .
;GG. /
}HH 	
_customerAppServiceJJ 
.JJ 
UpdateJJ "
(JJ" #
customerViewModelJJ# 4
)JJ4 5
;JJ5 6
returnLL 
ResponseLL 
(LL 
customerViewModelLL )
)LL) *
;LL* +
}MM 
[OO 

HttpDeleteOO 
]OO 
[PP 
	AuthorizePP 
(PP 
PolicyPP 
=PP 
$strPP /
,PP/ 0
RolesPP1 6
=PP7 8
RolesPP9 >
.PP> ?
AdminPP? D
)PPD E
]PPE F
[QQ 
RouteQQ 

(QQ
 
$strQQ  
)QQ  !
]QQ! "
publicRR 

IActionResultRR 
DeleteRR 
(RR  
GuidRR  $
idRR% '
)RR' (
{SS 
_customerAppServiceTT 
.TT 
RemoveTT "
(TT" #
idTT# %
)TT% &
;TT& '
returnVV 
ResponseVV 
(VV 
)VV 
;VV 
}WW 
[YY 
HttpGetYY 
]YY 
[ZZ 
AllowAnonymousZZ 
]ZZ 
[[[ 
Route[[ 

([[
 
$str[[ 2
)[[2 3
][[3 4
public\\ 

IActionResult\\ 
History\\  
(\\  !
Guid\\! %
id\\& (
)\\( )
{]] 
var^^ 
customerHistoryData^^ 
=^^  !
_customerAppService^^" 5
.^^5 6
GetAllHistory^^6 C
(^^C D
id^^D F
)^^F G
;^^G H
return__ 
Response__ 
(__ 
customerHistoryData__ +
)__+ ,
;__, -
}`` 
[bb 
HttpGetbb 
]bb 
[cc 
AllowAnonymouscc 
]cc 
[dd 
Routedd 

(dd
 
$strdd +
)dd+ ,
]dd, -
publicee 

IActionResultee 

Paginationee #
(ee# $
intee$ '
skipee( ,
,ee, -
intee. 1
takeee2 6
)ee6 7
{ff 
returngg 
Responsegg 
(gg 
_customerAppServicegg +
.gg+ ,
GetAllgg, 2
(gg2 3
skipgg3 7
,gg7 8
takegg9 =
)gg= >
)gg> ?
;gg? @
}hh 
}ii Œ
i/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Controllers/v1/RoleController.cs
	namespace

 	
DDD


 
.

 
Services

 
.

 
Api

 
.

 
Controllers

 &
.

& '
V1

' )
;

) *
[ 

ApiVersion 
( 
$str 
) 
] 
public 
class 
RoleController 
: 
ApiController +
{ 
private 
readonly 
RoleManager  
<  !
IdentityRole! -
>- .
_roleManager/ ;
;; <
public 

RoleController 
( 
RoleManager 
< 
IdentityRole  
>  !
roleManager" -
,- . 
INotificationHandler 
< 
DomainNotification /
>/ 0
notifications1 >
,> ?
IMediatorHandler 
mediator !
)! "
: 	
base
 
( 
notifications 
, 
mediator &
)& '
{ 
_roleManager 
= 
roleManager "
;" #
} 
[ 
HttpPost 
] 
public 

async 
Task 
< 
IActionResult #
># $
Create% +
(+ ,
CreateViewModel, ;
model< A
)A B
{ 
if 

( 
! 

ModelState 
. 
IsValid 
)  
{ 	"
NotifyModelStateErrors "
(" #
)# $
;$ %
return   
Response   
(   
model   !
)  ! "
;  " #
}!! 	
var$$ 
role$$ 
=$$ 
new$$ 
IdentityRole$$ #
($$# $
model$$$ )
.$$) *
Name$$* .
)$$. /
;$$/ 0
await%% 
_roleManager%% 
.%% 
CreateAsync%% &
(%%& '
role%%' +
)%%+ ,
;%%, -
return++ 
Response++ 
(++ 
)++ 
;++ 
},, 
}-- Ãñ
l/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Controllers/v1/AccountController.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
Controllers &
.& '
V1' )
;) *
[ 
	Authorize 

]
 
[ 

ApiVersion 
( 
$str 
) 
] 
public 
class 
AccountController 
:  
ApiController! .
{ 
private 
readonly 
UserManager  
<  !
ApplicationUser! 0
>0 1
_userManager2 >
;> ?
private 
readonly 
SignInManager "
<" #
ApplicationUser# 2
>2 3
_signInManager4 B
;B C
private 
readonly 
RoleManager  
<  !
IdentityRole! -
>- .
_roleManager/ ;
;; <
private 
readonly 
AuthDbContext "

_dbContext# -
;- .
private 
readonly 
IUser 
_user  
;  !
private 
readonly 
IJwtFactory  
_jwtFactory! ,
;, -
private 
readonly 
ILogger 
_logger $
;$ %
public   

AccountController   
(   
UserManager!! 
<!! 
ApplicationUser!! #
>!!# $
userManager!!% 0
,!!0 1
SignInManager"" 
<"" 
ApplicationUser"" %
>""% &
signInManager""' 4
,""4 5
RoleManager## 
<## 
IdentityRole##  
>##  !
roleManager##" -
,##- .
AuthDbContext$$ 
	dbContext$$ 
,$$  
IUser%% 
user%% 
,%% 
IJwtFactory&& 

jwtFactory&& 
,&& 
ILoggerFactory'' 
loggerFactory'' $
,''$ % 
INotificationHandler(( 
<(( 
DomainNotification(( /
>((/ 0
notifications((1 >
,((> ?
IMediatorHandler)) 
mediator)) !
)))! "
:** 	
base**
 
(** 
notifications** 
,** 
mediator** &
)**& '
{++ 
_userManager,, 
=,, 
userManager,, "
;,," #
_signInManager-- 
=-- 
signInManager-- &
;--& '
_roleManager.. 
=.. 
roleManager.. "
;.." #

_dbContext// 
=// 
	dbContext// 
;// 
_user00 
=00 
user00 
;00 
_jwtFactory11 
=11 

jwtFactory11  
;11  !
_logger22 
=22 
loggerFactory22 
.22  
CreateLogger22  ,
<22, -
AccountController22- >
>22> ?
(22? @
)22@ A
;22A B
}33 
[55 
HttpPost55 
]55 
[66 
AllowAnonymous66 
]66 
[77 
Route77 

(77
 
$str77 
)77 
]77 
public88 

async88 
Task88 
<88 
IActionResult88 #
>88# $
Login88% *
(88* +
[88+ ,
FromBody88, 4
]884 5
LoginViewModel886 D
model88E J
)88J K
{99 
if:: 

(:: 
!:: 

ModelState:: 
.:: 
IsValid:: 
)::  
{;; 	"
NotifyModelStateErrors<< "
(<<" #
)<<# $
;<<$ %
return== 
Response== 
(== 
)== 
;== 
}>> 	
varAA 
signInResultAA 
=AA 
awaitAA  
_signInManagerAA! /
.AA/ 0
PasswordSignInAsyncAA0 C
(AAC D
modelAAD I
.AAI J
EmailAAJ O
,AAO P
modelAAQ V
.AAV W
PasswordAAW _
,AA_ `
falseAAa f
,AAf g
trueAAh l
)AAl m
;AAm n
ifBB 

(BB 
!BB 
signInResultBB 
.BB 
	SucceededBB #
)BB# $
{CC 	
NotifyErrorDD 
(DD 
signInResultDD $
.DD$ %
ToStringDD% -
(DD- .
)DD. /
,DD/ 0
$strDD1 @
)DD@ A
;DDA B
returnEE 
ResponseEE 
(EE 
)EE 
;EE 
}FF 	
varII 
appUserII 
=II 
awaitII 
_userManagerII (
.II( )
FindByEmailAsyncII) 9
(II9 :
modelII: ?
.II? @
EmailII@ E
)IIE F
;IIF G
ifJJ 

(JJ 
appUserJJ 
isJJ 
nullJJ 
)JJ 
{KK 	
returnLL 
ResponseLL 
(LL 
)LL 
;LL 
}MM 	
_loggerQQ 
.QQ 
LogInformationQQ 
(QQ 
$numQQ  
,QQ  !
$strQQ" 3
)QQ3 4
;QQ4 5
returnRR 
ResponseRR 
(RR 
awaitRR 
GenerateTokenRR +
(RR+ ,
appUserRR, 3
)RR3 4
)RR4 5
;RR5 6
}SS 
[UU 
HttpPostUU 
]UU 
[VV 
AllowAnonymousVV 
]VV 
[WW 
RouteWW 

(WW
 
$strWW 
)WW 
]WW 
publicXX 

asyncXX 
TaskXX 
<XX 
IActionResultXX #
>XX# $
RegisterXX% -
(XX- .
RegisterViewModelXX. ?
modelXX@ E
)XXE F
{YY 
ifZZ 

(ZZ 
!ZZ 

ModelStateZZ 
.ZZ 
IsValidZZ 
)ZZ  
{[[ 	"
NotifyModelStateErrors\\ "
(\\" #
)\\# $
;\\$ %
return]] 
Response]] 
(]] 
)]] 
;]] 
}^^ 	
varaa 
appUseraa 
=aa 
newaa 
ApplicationUseraa )
{aa* +
UserNameaa, 4
=aa5 6
modelaa7 <
.aa< =
Emailaa= B
,aaB C
EmailaaD I
=aaJ K
modelaaL Q
.aaQ R
EmailaaR W
}aaX Y
;aaY Z
varbb 
identityResultbb 
=bb 
awaitbb "
_userManagerbb# /
.bb/ 0
CreateAsyncbb0 ;
(bb; <
appUserbb< C
,bbC D
modelbbE J
.bbJ K
PasswordbbK S
)bbS T
;bbT U
ifcc 

(cc 
!cc 
identityResultcc 
.cc 
	Succeededcc %
)cc% &
{dd 	
AddIdentityErrorsee 
(ee 
identityResultee ,
)ee, -
;ee- .
returnff 
Responseff 
(ff 
)ff 
;ff 
}gg 	
identityResultjj 
=jj 
awaitjj 
_userManagerjj +
.jj+ ,
AddToRoleAsyncjj, :
(jj: ;
appUserjj; B
,jjB C
$strjjD K
)jjK L
;jjL M
ifkk 

(kk 
!kk 
identityResultkk 
.kk 
	Succeededkk %
)kk% &
{ll 	
AddIdentityErrorsmm 
(mm 
identityResultmm ,
)mm, -
;mm- .
returnnn 
Responsenn 
(nn 
)nn 
;nn 
}oo 	
varrr 

userClaimsrr 
=rr 
newrr 
Listrr !
<rr! "
Claimrr" '
>rr' (
{ss 	
newtt 
Claimtt 
(tt 
$strtt '
,tt' (
$strtt) 0
)tt0 1
,tt1 2
newuu 
Claimuu 
(uu 
$struu (
,uu( )
$struu* 2
)uu2 3
,uu3 4
}vv 	
;vv	 

awaitww 
_userManagerww 
.ww 
AddClaimsAsyncww )
(ww) *
appUserww* 1
,ww1 2

userClaimsww3 =
)ww= >
;ww> ?
_logger|| 
.|| 
LogInformation|| 
(|| 
$num||  
,||  !
$str||" M
)||M N
;||N O
return}} 
Response}} 
(}} 
)}} 
;}} 
}~~ 
[
ÄÄ 
HttpPost
ÄÄ 
]
ÄÄ 
[
ÅÅ 
AllowAnonymous
ÅÅ 
]
ÅÅ 
[
ÇÇ 
Route
ÇÇ 

(
ÇÇ
 
$str
ÇÇ 
)
ÇÇ 
]
ÇÇ 
public
ÉÉ 

async
ÉÉ 
Task
ÉÉ 
<
ÉÉ 
IActionResult
ÉÉ #
>
ÉÉ# $
Refresh
ÉÉ% ,
(
ÉÉ, -
TokenViewModel
ÉÉ- ;
model
ÉÉ< A
)
ÉÉA B
{
ÑÑ 
if
ÖÖ 

(
ÖÖ 
!
ÖÖ 

ModelState
ÖÖ 
.
ÖÖ 
IsValid
ÖÖ 
)
ÖÖ  
{
ÜÜ 	$
NotifyModelStateErrors
áá "
(
áá" #
)
áá# $
;
áá$ %
return
àà 
Response
àà 
(
àà 
)
àà 
;
àà 
}
ââ 	
var
åå !
refreshTokenCurrent
åå 
=
åå  !

_dbContext
åå" ,
.
åå, -
RefreshTokens
åå- :
.
åå: ;
SingleOrDefault
åå; J
(
ååJ K
x
çç 
=>
çç 
x
çç 
.
çç 
Token
çç 
==
çç 
model
çç !
.
çç! "
RefreshToken
çç" .
&&
çç/ 1
!
çç2 3
x
çç3 4
.
çç4 5
Used
çç5 9
&&
çç: <
!
çç= >
x
çç> ?
.
çç? @
Invalidated
çç@ K
)
ççK L
;
ççL M
if
éé 

(
éé !
refreshTokenCurrent
éé 
is
éé  "
null
éé# '
)
éé' (
{
èè 	
NotifyError
êê 
(
êê 
$str
êê &
,
êê& '
$str
êê( F
)
êêF G
;
êêG H
return
ëë 
Response
ëë 
(
ëë 
)
ëë 
;
ëë 
}
íí 	
if
îî 

(
îî !
refreshTokenCurrent
îî 
.
îî  

ExpiryDate
îî  *
<
îî+ ,
DateTime
îî- 5
.
îî5 6
UtcNow
îî6 <
)
îî< =
{
ïï 	!
refreshTokenCurrent
óó 
.
óó  
Invalidated
óó  +
=
óó, -
true
óó. 2
;
óó2 3
await
òò 

_dbContext
òò 
.
òò 
SaveChangesAsync
òò -
(
òò- .
)
òò. /
;
òò/ 0
NotifyError
ôô 
(
ôô 
$str
ôô &
,
ôô& '
$str
ôô( ?
)
ôô? @
;
ôô@ A
return
öö 
Response
öö 
(
öö 
)
öö 
;
öö 
}
õõ 	
var
ûû 
appUser
ûû 
=
ûû 
await
ûû 
_userManager
ûû (
.
ûû( )
FindByIdAsync
ûû) 6
(
ûû6 7!
refreshTokenCurrent
ûû7 J
.
ûûJ K
UserId
ûûK Q
)
ûûQ R
;
ûûR S
if
üü 

(
üü 
appUser
üü 
is
üü 
null
üü 
)
üü 
{
†† 	
NotifyError
°° 
(
°° 
$str
°° 
,
°° 
$str
°°  5
)
°°5 6
;
°°6 7
return
¢¢ 
Response
¢¢ 
(
¢¢ 
)
¢¢ 
;
¢¢ 
}
££ 	!
refreshTokenCurrent
™™ 
.
™™ 
Used
™™  
=
™™! "
true
™™# '
;
™™' (
await
´´ 

_dbContext
´´ 
.
´´ 
SaveChangesAsync
´´ )
(
´´) *
)
´´* +
;
´´+ ,
return
≠≠ 
Response
≠≠ 
(
≠≠ 
await
≠≠ 
GenerateToken
≠≠ +
(
≠≠+ ,
appUser
≠≠, 3
)
≠≠3 4
)
≠≠4 5
;
≠≠5 6
}
ÆÆ 
[
∞∞ 
HttpGet
∞∞ 
]
∞∞ 
[
±± 
Route
±± 

(
±±
 
$str
±± 
)
±± 
]
±± 
public
≤≤ 

IActionResult
≤≤ 

GetCurrent
≤≤ #
(
≤≤# $
)
≤≤$ %
{
≥≥ 
return
¥¥ 
Response
¥¥ 
(
¥¥ 
new
¥¥ 
{
µµ 	
IsAuthenticated
∂∂ 
=
∂∂ 
_user
∂∂ #
.
∂∂# $
IsAuthenticated
∂∂$ 3
(
∂∂3 4
)
∂∂4 5
,
∂∂5 6
ClaimsIdentity
∑∑ 
=
∑∑ 
_user
∑∑ "
.
∑∑" #
GetClaimsIdentity
∑∑# 4
(
∑∑4 5
)
∑∑5 6
.
∑∑6 7
Select
∑∑7 =
(
∑∑= >
x
∑∑> ?
=>
∑∑@ B
new
∑∑C F
{
∑∑G H
x
∑∑I J
.
∑∑J K
Type
∑∑K O
,
∑∑O P
x
∑∑Q R
.
∑∑R S
Value
∑∑S X
}
∑∑Y Z
)
∑∑Z [
,
∑∑[ \
}
∏∏ 	
)
∏∏	 

;
∏∏
 
}
ππ 
private
ªª 
async
ªª 
Task
ªª 
<
ªª 
TokenViewModel
ªª %
>
ªª% &
GenerateToken
ªª' 4
(
ªª4 5
ApplicationUser
ªª5 D
appUser
ªªE L
)
ªªL M
{
ºº 
if
ΩΩ 

(
ΩΩ 
appUser
ΩΩ 
is
ΩΩ 
null
ΩΩ 
||
ΩΩ 
string
ΩΩ %
.
ΩΩ% &
IsNullOrEmpty
ΩΩ& 3
(
ΩΩ3 4
appUser
ΩΩ4 ;
.
ΩΩ; <
Email
ΩΩ< A
)
ΩΩA B
)
ΩΩB C
{
ææ 	
return
øø 
new
øø 
TokenViewModel
øø %
(
øø% &
)
øø& '
;
øø' (
}
¿¿ 	
var
√√ 
claimsIdentity
√√ 
=
√√ 
new
√√  
ClaimsIdentity
√√! /
(
√√/ 0
)
√√0 1
;
√√1 2
claimsIdentity
ƒƒ 
.
ƒƒ 
AddClaim
ƒƒ 
(
ƒƒ  
new
ƒƒ  #
Claim
ƒƒ$ )
(
ƒƒ) *%
JwtRegisteredClaimNames
ƒƒ* A
.
ƒƒA B
Email
ƒƒB G
,
ƒƒG H
appUser
ƒƒI P
.
ƒƒP Q
Email
ƒƒQ V
)
ƒƒV W
)
ƒƒW X
;
ƒƒX Y
claimsIdentity
≈≈ 
.
≈≈ 
AddClaim
≈≈ 
(
≈≈  
new
≈≈  #
Claim
≈≈$ )
(
≈≈) *

ClaimTypes
≈≈* 4
.
≈≈4 5
NameIdentifier
≈≈5 C
,
≈≈C D
appUser
≈≈E L
.
≈≈L M
Id
≈≈M O
)
≈≈O P
)
≈≈P Q
;
≈≈Q R
var
»» 

userClaims
»» 
=
»» 
await
»» 
_userManager
»» +
.
»»+ ,
GetClaimsAsync
»», :
(
»»: ;
appUser
»»; B
)
»»B C
;
»»C D
claimsIdentity
…… 
.
…… 
	AddClaims
……  
(
……  !

userClaims
……! +
)
……+ ,
;
……, -
var
ÃÃ 
	userRoles
ÃÃ 
=
ÃÃ 
await
ÃÃ 
_userManager
ÃÃ *
.
ÃÃ* +
GetRolesAsync
ÃÃ+ 8
(
ÃÃ8 9
appUser
ÃÃ9 @
)
ÃÃ@ A
;
ÃÃA B
claimsIdentity
ÕÕ 
.
ÕÕ 
	AddClaims
ÕÕ  
(
ÕÕ  !
	userRoles
ÕÕ! *
.
ÕÕ* +
Select
ÕÕ+ 1
(
ÕÕ1 2
role
ÕÕ2 6
=>
ÕÕ7 9
new
ÕÕ: =
Claim
ÕÕ> C
(
ÕÕC D
ClaimsIdentity
ÕÕD R
.
ÕÕR S"
DefaultRoleClaimType
ÕÕS g
,
ÕÕg h
role
ÕÕi m
)
ÕÕm n
)
ÕÕn o
)
ÕÕo p
;
ÕÕp q
foreach
““ 
(
““ 
var
““ 
userRole
““ 
in
““  
	userRoles
““! *
)
““* +
{
”” 	
var
‘‘ 
role
‘‘ 
=
‘‘ 
await
‘‘ 
_roleManager
‘‘ )
.
‘‘) *
FindByNameAsync
‘‘* 9
(
‘‘9 :
userRole
‘‘: B
)
‘‘B C
;
‘‘C D
if
’’ 
(
’’ 
role
’’ 
is
’’ 
not
’’ 
null
’’  
)
’’  !
{
÷÷ 
var
◊◊ 

roleClaims
◊◊ 
=
◊◊  
await
◊◊! &
_roleManager
◊◊' 3
.
◊◊3 4
GetClaimsAsync
◊◊4 B
(
◊◊B C
role
◊◊C G
)
◊◊G H
;
◊◊H I
claimsIdentity
ÿÿ 
.
ÿÿ 
	AddClaims
ÿÿ (
(
ÿÿ( )

roleClaims
ÿÿ) 3
)
ÿÿ3 4
;
ÿÿ4 5
}
ŸŸ 
}
⁄⁄ 	
var
›› 
jwtToken
›› 
=
›› 
await
›› 
_jwtFactory
›› (
.
››( )
GenerateJwtToken
››) 9
(
››9 :
claimsIdentity
››: H
)
››H I
;
››I J
var
‡‡ 
refreshToken
‡‡ 
=
‡‡ 
new
‡‡ 
RefreshToken
‡‡ +
{
·· 	
Token
‚‚ 
=
‚‚ 
Guid
‚‚ 
.
‚‚ 
NewGuid
‚‚  
(
‚‚  !
)
‚‚! "
.
‚‚" #
ToString
‚‚# +
(
‚‚+ ,
$str
‚‚, /
)
‚‚/ 0
,
‚‚0 1
UserId
„„ 
=
„„ 
appUser
„„ 
.
„„ 
Id
„„ 
,
„„  
CreationDate
‰‰ 
=
‰‰ 
DateTime
‰‰ #
.
‰‰# $
UtcNow
‰‰$ *
,
‰‰* +

ExpiryDate
ÂÂ 
=
ÂÂ 
DateTime
ÂÂ !
.
ÂÂ! "
UtcNow
ÂÂ" (
.
ÂÂ( )

AddMinutes
ÂÂ) 3
(
ÂÂ3 4
$num
ÂÂ4 6
)
ÂÂ6 7
,
ÂÂ7 8
JwtId
ÊÊ 
=
ÊÊ 
jwtToken
ÊÊ 
.
ÊÊ 
JwtId
ÊÊ "
,
ÊÊ" #
}
ÁÁ 	
;
ÁÁ	 

await
ËË 

_dbContext
ËË 
.
ËË 
RefreshTokens
ËË &
.
ËË& '
AddAsync
ËË' /
(
ËË/ 0
refreshToken
ËË0 <
)
ËË< =
;
ËË= >
await
ÈÈ 

_dbContext
ÈÈ 
.
ÈÈ 
SaveChangesAsync
ÈÈ )
(
ÈÈ) *
)
ÈÈ* +
;
ÈÈ+ ,
return
ÎÎ 
new
ÎÎ 
TokenViewModel
ÎÎ !
{
ÏÏ 	
AccessToken
ÌÌ 
=
ÌÌ 
jwtToken
ÌÌ "
.
ÌÌ" #
AccessToken
ÌÌ# .
,
ÌÌ. /
RefreshToken
ÓÓ 
=
ÓÓ 
refreshToken
ÓÓ '
.
ÓÓ' (
Token
ÓÓ( -
,
ÓÓ- .
}
ÔÔ 	
;
ÔÔ	 

}
 
}ÒÒ í(
e/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Controllers/ApiController.cs
	namespace		 	
DDD		
 
.		 
Services		 
.		 
Api		 
.		 
Controllers		 &
;		& '
[ 
ApiController 
] 
[ 
Route 
( 
$str /
)/ 0
]0 1
public 
abstract 
class 
ApiController #
:$ %
ControllerBase& 4
{ 
private 
readonly %
DomainNotificationHandler .
_notifications/ =
;= >
private 
readonly 
IMediatorHandler %
	_mediator& /
;/ 0
	protected 
ApiController 
(  
INotificationHandler 
< 
DomainNotification /
>/ 0
notifications1 >
,> ?
IMediatorHandler 
mediator !
)! "
{ 
_notifications 
= 
( %
DomainNotificationHandler 3
)3 4
notifications4 A
;A B
	_mediator 
= 
mediator 
; 
} 
	protected 
IEnumerable 
< 
DomainNotification ,
>, -
Notifications. ;
=>< >
_notifications? M
.M N
GetNotificationsN ^
(^ _
)_ `
;` a
	protected 
bool 
IsValidOperation #
(# $
)$ %
{ 
return   
!   
_notifications   
.   
HasNotifications   /
(  / 0
)  0 1
;  1 2
}!! 
	protected## 
new## 
IActionResult## 
Response##  (
(##( )
object##) /
result##0 6
=##7 8
null##9 =
)##= >
{$$ 
if%% 

(%% 
IsValidOperation%% 
(%% 
)%% 
)%% 
{&& 	
return'' 
Ok'' 
('' 
new'' 
{(( 
success)) 
=)) 
true)) 
,)) 
data** 
=** 
result** 
,** 
}++ 
)++ 
;++ 
},, 	
return.. 

BadRequest.. 
(.. 
new.. 
{// 	
success00 
=00 
false00 
,00 
errors11 
=11 
_notifications11 #
.11# $
GetNotifications11$ 4
(114 5
)115 6
.116 7
Select117 =
(11= >
n11> ?
=>11@ B
n11C D
.11D E
Value11E J
)11J K
,11K L
}22 	
)22	 

;22
 
}33 
	protected55 
void55 "
NotifyModelStateErrors55 )
(55) *
)55* +
{66 
var77 
erros77 
=77 

ModelState77 
.77 
Values77 %
.77% &

SelectMany77& 0
(770 1
v771 2
=>773 5
v776 7
.777 8
Errors778 >
)77> ?
;77? @
foreach88 
(88 
var88 
erro88 
in88 
erros88 "
)88" #
{99 	
var:: 
erroMsg:: 
=:: 
erro:: 
.:: 
	Exception:: (
==::) +
null::, 0
?::1 2
erro::3 7
.::7 8
ErrorMessage::8 D
:::E F
erro::G K
.::K L
	Exception::L U
.::U V
Message::V ]
;::] ^
NotifyError;; 
(;; 
string;; 
.;; 
Empty;; $
,;;$ %
erroMsg;;& -
);;- .
;;;. /
}<< 	
}== 
	protected?? 
void?? 
NotifyError?? 
(?? 
string?? %
code??& *
,??* +
string??, 2
message??3 :
)??: ;
{@@ 
	_mediatorAA 
.AA 

RaiseEventAA 
(AA 
newAA  
DomainNotificationAA! 3
(AA3 4
codeAA4 8
,AA8 9
messageAA: A
)AAA B
)AAB C
;AAC D
}BB 
	protectedDD 
voidDD 
AddIdentityErrorsDD $
(DD$ %
IdentityResultDD% 3
resultDD4 :
)DD: ;
{EE 
foreachFF 
(FF 
varFF 
errorFF 
inFF 
resultFF $
.FF$ %
ErrorsFF% +
)FF+ ,
{GG 	
NotifyErrorHH 
(HH 
resultHH 
.HH 
ToStringHH '
(HH' (
)HH( )
,HH) *
errorHH+ 0
.HH0 1
DescriptionHH1 <
)HH< =
;HH= >
}II 	
}JJ 
}KK ı
j/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Configurations/AutoMapperSetup.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
Configurations )
;) *
public 
static 
class 
AutoMapperSetup #
{ 
public 

static 
void 
AddAutoMapperSetup )
() *
this* .
IServiceCollection/ A
servicesB J
)J K
{ 
if		 

(		 
services		 
==		 
null		 
)		 
{

 	
throw 
new !
ArgumentNullException +
(+ ,
nameof, 2
(2 3
services3 ;
); <
)< =
;= >
} 	
services 
. 
AddAutoMapper 
( 
AutoMapperConfig /
./ 0
RegisterMappings0 @
(@ A
)A B
)B C
;C D
} 
} Ú
u/home/j/Writing/Survey refatora√ß√£o/AspNetCore-DDD/Src/DDD.Services.Api/Configurations/AddRequiredHeaderParameter.cs
	namespace 	
DDD
 
. 
Services 
. 
Api 
. 
Configurations )
;) *
public 
class &
AddRequiredHeaderParameter '
:( )
IOperationFilter* :
{ 
public		 

void		 
Apply		 
(		 
OpenApiOperation		 &
	operation		' 0
,		0 1"
OperationFilterContext		2 H
context		I P
)		P Q
{

 
	operation 
. 

Parameters 
. 
Add  
(  !
new! $
OpenApiParameter% 5
{ 	
Name 
= 
$str %
,% &
In 
= 
ParameterLocation "
." #
Header# )
,) *
Required 
= 
true 
, 
} 	
)	 

;
 
} 
} 