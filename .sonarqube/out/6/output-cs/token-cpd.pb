�
g/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/ViewModels/CustomerViewModel.cs
	namespace 	
DDD
 
. 
Application 
. 

ViewModels $
;$ %
public 
class 
CustomerViewModel 
{ 
[		 
Key		 
]		 	
public

 

Guid

 
Id

 
{

 
get

 
;

 
set

 
;

 
}

  
[ 
Required 
( 
ErrorMessage 
= 
$str 3
)3 4
]4 5
[ 
	MinLength 
( 
$num 
) 
] 
[ 
	MaxLength 
( 
$num 
) 
] 
[ 
DisplayName 
( 
$str 
) 
] 
public 

string 
Name 
{ 
get 
; 
set !
;! "
}# $
[ 
Required 
( 
ErrorMessage 
= 
$str 5
)5 6
]6 7
[ 
EmailAddress 
] 
[ 
DisplayName 
( 
$str 
) 
] 
public 

string 
Email 
{ 
get 
; 
set "
;" #
}$ %
[ 
Required 
( 
ErrorMessage 
= 
$str 8
)8 9
]9 :
[ 
DisplayFormat 
( !
ApplyFormatInEditMode (
=) *
true+ /
,/ 0
DataFormatString1 A
=B C
$strD T
)T U
]U V
[ 
DataType 
( 
DataType 
. 
Date 
, 
ErrorMessage )
=* +
$str, F
)F G
]G H
[ 
DisplayName 
( 
$str 
) 
] 
public 

DateTime 
	BirthDate 
{ 
get  #
;# $
set% (
;( )
}* +
} �+
f/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/Services/CustomerAppService.cs
	namespace 	
DDD
 
. 
Application 
. 
Services "
;" #
public 
class 
CustomerAppService 
:  !
ICustomerAppService" 5
{ 
private 
readonly 
IMapper 
_mapper $
;$ %
private 
readonly 
ICustomerRepository (
_customerRepository) <
;< =
private 
readonly !
IEventStoreRepository *!
_eventStoreRepository+ @
;@ A
private 
readonly 
IMediatorHandler %
_bus& *
;* +
public 

CustomerAppService 
( 
IMapper 
mapper 
, 
ICustomerRepository 
customerRepository .
,. /
IMediatorHandler 
bus 
, !
IEventStoreRepository  
eventStoreRepository 2
)2 3
{ 
_mapper 
= 
mapper 
; 
_customerRepository   
=   
customerRepository   0
;  0 1
_bus!! 
=!! 
bus!! 
;!! !
_eventStoreRepository"" 
=""  
eventStoreRepository""  4
;""4 5
}## 
public%% 

IEnumerable%% 
<%% 
CustomerViewModel%% (
>%%( )
GetAll%%* 0
(%%0 1
)%%1 2
{&& 
return'' 
_customerRepository'' "
.''" #
GetAll''# )
('') *
)''* +
.''+ ,
	ProjectTo'', 5
<''5 6
CustomerViewModel''6 G
>''G H
(''H I
_mapper''I P
.''P Q!
ConfigurationProvider''Q f
)''f g
;''g h
}(( 
public** 

IEnumerable** 
<** 
CustomerViewModel** (
>**( )
GetAll*** 0
(**0 1
int**1 4
skip**5 9
,**9 :
int**; >
take**? C
)**C D
{++ 
return,, 
_customerRepository,, "
.,," #
GetAll,,# )
(,,) *
new,,* -0
$CustomerFilterPaginatedSpecification,,. R
(,,R S
skip,,S W
,,,W X
take,,Y ]
),,] ^
),,^ _
.-- 
	ProjectTo-- 
<-- 
CustomerViewModel-- (
>--( )
(--) *
_mapper--* 1
.--1 2!
ConfigurationProvider--2 G
)--G H
;--H I
}.. 
public00 

CustomerViewModel00 
GetById00 $
(00$ %
Guid00% )
id00* ,
)00, -
{11 
return22 
_mapper22 
.22 
Map22 
<22 
CustomerViewModel22 ,
>22, -
(22- .
_customerRepository22. A
.22A B
GetById22B I
(22I J
id22J L
)22L M
)22M N
;22N O
}33 
public55 

void55 
Register55 
(55 
CustomerViewModel55 *
customerViewModel55+ <
)55< =
{66 
var77 
registerCommand77 
=77 
_mapper77 %
.77% &
Map77& )
<77) *&
RegisterNewCustomerCommand77* D
>77D E
(77E F
customerViewModel77F W
)77W X
;77X Y
_bus88 
.88 
SendCommand88 
(88 
registerCommand88 (
)88( )
;88) *
}99 
public;; 

void;; 
Update;; 
(;; 
CustomerViewModel;; (
customerViewModel;;) :
);;: ;
{<< 
var== 
updateCommand== 
=== 
_mapper== #
.==# $
Map==$ '
<==' (!
UpdateCustomerCommand==( =
>=== >
(==> ?
customerViewModel==? P
)==P Q
;==Q R
_bus>> 
.>> 
SendCommand>> 
(>> 
updateCommand>> &
)>>& '
;>>' (
}?? 
publicAA 

voidAA 
RemoveAA 
(AA 
GuidAA 
idAA 
)AA 
{BB 
varCC 
removeCommandCC 
=CC 
newCC !
RemoveCustomerCommandCC  5
(CC5 6
idCC6 8
)CC8 9
;CC9 :
_busDD 
.DD 
SendCommandDD 
(DD 
removeCommandDD &
)DD& '
;DD' (
}EE 
publicGG 

IListGG 
<GG 
CustomerHistoryDataGG $
>GG$ %
GetAllHistoryGG& 3
(GG3 4
GuidGG4 8
idGG9 ;
)GG; <
{HH 
returnII 
CustomerHistoryII 
.II '
ToJavaScriptCustomerHistoryII :
(II: ;!
_eventStoreRepositoryII; P
.IIP Q
AllIIQ T
(IIT U
idIIU W
)IIW X
)IIX Y
;IIY Z
}JJ 
publicLL 

voidLL 
DisposeLL 
(LL 
)LL 
{MM 
GCNN 

.NN
 
SuppressFinalizeNN 
(NN 
thisNN  
)NN  !
;NN! "
}OO 
}PP �
i/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/Interfaces/ICustomerAppService.cs
	namespace 	
DDD
 
. 
Application 
. 

Interfaces $
;$ %
public		 
	interface		 
ICustomerAppService		 $
:		% &
IDisposable		' 2
{

 
void 
Register	 
( 
CustomerViewModel #
customerViewModel$ 5
)5 6
;6 7
IEnumerable 
< 
CustomerViewModel !
>! "
GetAll# )
() *
)* +
;+ ,
IEnumerable 
< 
CustomerViewModel !
>! "
GetAll# )
() *
int* -
skip. 2
,2 3
int4 7
take8 <
)< =
;= >
CustomerViewModel 
GetById 
( 
Guid "
id# %
)% &
;& '
void 
Update	 
( 
CustomerViewModel !
customerViewModel" 3
)3 4
;4 5
void 
Remove	 
( 
Guid 
id 
) 
; 
IList 	
<	 

CustomerHistoryData
 
> 
GetAllHistory ,
(, -
Guid- 1
id2 4
)4 5
;5 6
} �
v/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/EventSourcedNormalizers/CustomerHistoryData.cs
	namespace 	
DDD
 
. 
Application 
. #
EventSourcedNormalizers 1
;1 2
public 
class 
CustomerHistoryData  
{ 
public 

string 
Action 
{ 
get 
; 
set  #
;# $
}% &
public 

string 
Id 
{ 
get 
; 
set 
;  
}! "
public		 

string		 
Name		 
{		 
get		 
;		 
set		 !
;		! "
}		# $
public 

string 
Email 
{ 
get 
; 
set "
;" #
}$ %
public 

string 
	BirthDate 
{ 
get !
;! "
set# &
;& '
}( )
public 

string 
When 
{ 
get 
; 
set !
;! "
}# $
public 

string 
Who 
{ 
get 
; 
set  
;  !
}" #
} �J
r/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/EventSourcedNormalizers/CustomerHistory.cs
	namespace 	
DDD
 
. 
Application 
. #
EventSourcedNormalizers 1
;1 2
public

 
class

 
CustomerHistory

 
{ 
public 

static 
IList 
< 
CustomerHistoryData +
>+ ,
HistoryData- 8
{9 :
get; >
;> ?
set@ C
;C D
}E F
public 

static 
IList 
< 
CustomerHistoryData +
>+ ,'
ToJavaScriptCustomerHistory- H
(H I
IListI N
<N O
StoredEventO Z
>Z [
storedEvents\ h
)h i
{ 
HistoryData 
= 
new 
List 
< 
CustomerHistoryData 2
>2 3
(3 4
)4 5
;5 6'
CustomerHistoryDeserializer #
(# $
storedEvents$ 0
)0 1
;1 2
var 
sorted 
= 
HistoryData  
.  !
OrderBy! (
(( )
c) *
=>+ -
c. /
./ 0
When0 4
)4 5
;5 6
var 
list 
= 
new 
List 
< 
CustomerHistoryData /
>/ 0
(0 1
)1 2
;2 3
var 
last 
= 
new 
CustomerHistoryData *
(* +
)+ ,
;, -
foreach 
( 
var 
change 
in 
sorted %
)% &
{ 	
var 
jsSlot 
= 
new 
CustomerHistoryData 0
{ 
Id 
= 
change 
. 
Id 
== !
Guid" &
.& '
Empty' ,
., -
ToString- 5
(5 6
)6 7
||8 :
change; A
.A B
IdB D
==E G
lastH L
.L M
IdM O
? 
string 
. 
Empty "
: 
change 
. 
Id 
,  
Name 
= 
string 
. 
IsNullOrWhiteSpace 0
(0 1
change1 7
.7 8
Name8 <
)< =
||> @
changeA G
.G H
NameH L
==M O
lastP T
.T U
NameU Y
? 
string 
. 
Empty "
:   
change   
.   
Name   !
,  ! "
Email!! 
=!! 
string!! 
.!! 
IsNullOrWhiteSpace!! 1
(!!1 2
change!!2 8
.!!8 9
Email!!9 >
)!!> ?
||!!@ B
change!!C I
.!!I J
Email!!J O
==!!P R
last!!S W
.!!W X
Email!!X ]
?"" 
string"" 
."" 
Empty"" "
:## 
change## 
.## 
Email## "
,##" #
	BirthDate$$ 
=$$ 
string$$ "
.$$" #
IsNullOrWhiteSpace$$# 5
($$5 6
change$$6 <
.$$< =
	BirthDate$$= F
)$$F G
||$$H J
change$$K Q
.$$Q R
	BirthDate$$R [
==$$\ ^
last$$_ c
.$$c d
	BirthDate$$d m
?%% 
string%% 
.%% 
Empty%% "
:&& 
change&& 
.&& 
	BirthDate&& &
.&&& '
	Substring&&' 0
(&&0 1
$num&&1 2
,&&2 3
$num&&4 6
)&&6 7
,&&7 8
Action'' 
='' 
string'' 
.''  
IsNullOrWhiteSpace''  2
(''2 3
change''3 9
.''9 :
Action'': @
)''@ A
?''B C
string''D J
.''J K
Empty''K P
:''Q R
change''S Y
.''Y Z
Action''Z `
,''` a
When(( 
=(( 
change(( 
.(( 
When(( "
,((" #
Who)) 
=)) 
change)) 
.)) 
Who))  
,))  !
}** 
;** 
list,, 
.,, 
Add,, 
(,, 
jsSlot,, 
),, 
;,, 
last-- 
=-- 
change-- 
;-- 
}.. 	
return00 
list00 
;00 
}11 
private33 
static33 
void33 '
CustomerHistoryDeserializer33 3
(333 4
IEnumerable334 ?
<33? @
StoredEvent33@ K
>33K L
storedEvents33M Y
)33Y Z
{44 
foreach55 
(55 
var55 
e55 
in55 
storedEvents55 &
)55& '
{66 	
var77 
slot77 
=77 
new77 
CustomerHistoryData77 .
(77. /
)77/ 0
;770 1
dynamic88 
values88 
;88 
switch:: 
(:: 
e:: 
.:: 
MessageType:: !
)::! "
{;; 
case<< 
$str<< .
:<<. /
values== 
=== 
JsonSerializer== +
.==+ ,
Deserialize==, 7
<==7 8

Dictionary==8 B
<==B C
string==C I
,==I J
string==K Q
>==Q R
>==R S
(==S T
e==T U
.==U V
Data==V Z
)==Z [
;==[ \
slot>> 
.>> 
	BirthDate>> "
=>># $
values>>% +
[>>+ ,
$str>>, 7
]>>7 8
;>>8 9
slot?? 
.?? 
Email?? 
=??  
values??! '
[??' (
$str??( /
]??/ 0
;??0 1
slot@@ 
.@@ 
Name@@ 
=@@ 
values@@  &
[@@& '
$str@@' -
]@@- .
;@@. /
slotAA 
.AA 
ActionAA 
=AA  !
$strAA" .
;AA. /
slotBB 
.BB 
WhenBB 
=BB 
valuesBB  &
[BB& '
$strBB' 2
]BB2 3
;BB3 4
slotCC 
.CC 
IdCC 
=CC 
valuesCC $
[CC$ %
$strCC% )
]CC) *
;CC* +
slotDD 
.DD 
WhoDD 
=DD 
eDD  
.DD  !
UserDD! %
;DD% &
breakEE 
;EE 
caseFF 
$strFF +
:FF+ ,
valuesGG 
=GG 
JsonSerializerGG +
.GG+ ,
DeserializeGG, 7
<GG7 8

DictionaryGG8 B
<GGB C
stringGGC I
,GGI J
stringGGK Q
>GGQ R
>GGR S
(GGS T
eGGT U
.GGU V
DataGGV Z
)GGZ [
;GG[ \
slotHH 
.HH 
	BirthDateHH "
=HH# $
valuesHH% +
[HH+ ,
$strHH, 7
]HH7 8
;HH8 9
slotII 
.II 
EmailII 
=II  
valuesII! '
[II' (
$strII( /
]II/ 0
;II0 1
slotJJ 
.JJ 
NameJJ 
=JJ 
valuesJJ  &
[JJ& '
$strJJ' -
]JJ- .
;JJ. /
slotKK 
.KK 
ActionKK 
=KK  !
$strKK" +
;KK+ ,
slotLL 
.LL 
WhenLL 
=LL 
valuesLL  &
[LL& '
$strLL' 2
]LL2 3
;LL3 4
slotMM 
.MM 
IdMM 
=MM 
valuesMM $
[MM$ %
$strMM% )
]MM) *
;MM* +
slotNN 
.NN 
WhoNN 
=NN 
eNN  
.NN  !
UserNN! %
;NN% &
breakOO 
;OO 
casePP 
$strPP +
:PP+ ,
valuesQQ 
=QQ 
JsonSerializerQQ +
.QQ+ ,
DeserializeQQ, 7
<QQ7 8

DictionaryQQ8 B
<QQB C
stringQQC I
,QQI J
stringQQK Q
>QQQ R
>QQR S
(QQS T
eQQT U
.QQU V
DataQQV Z
)QQZ [
;QQ[ \
slotRR 
.RR 
ActionRR 
=RR  !
$strRR" +
;RR+ ,
slotSS 
.SS 
WhenSS 
=SS 
valuesSS  &
[SS& '
$strSS' 2
]SS2 3
;SS3 4
slotTT 
.TT 
IdTT 
=TT 
valuesTT $
[TT$ %
$strTT% )
]TT) *
;TT* +
slotUU 
.UU 
WhoUU 
=UU 
eUU  
.UU  !
UserUU! %
;UU% &
breakVV 
;VV 
}WW 
HistoryDataYY 
.YY 
AddYY 
(YY 
slotYY  
)YY  !
;YY! "
}ZZ 	
}[[ 
}\\ �
u/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/AutoMapper/ViewModelToDomainMappingProfile.cs
	namespace 	
DDD
 
. 
Application 
. 

AutoMapper $
;$ %
public 
class +
ViewModelToDomainMappingProfile ,
:- .
Profile/ 6
{		 
public

 
+
ViewModelToDomainMappingProfile

 *
(

* +
)

+ ,
{ 
	CreateMap 
< 
CustomerViewModel #
,# $&
RegisterNewCustomerCommand% ?
>? @
(@ A
)A B
. 
ConstructUsing 
( 
c 
=>  
new! $&
RegisterNewCustomerCommand% ?
(? @
c@ A
.A B
NameB F
,F G
cH I
.I J
EmailJ O
,O P
cQ R
.R S
	BirthDateS \
)\ ]
)] ^
;^ _
	CreateMap 
< 
CustomerViewModel #
,# $!
UpdateCustomerCommand% :
>: ;
(; <
)< =
. 
ConstructUsing 
( 
c 
=>  
new! $!
UpdateCustomerCommand% :
(: ;
c; <
.< =
Id= ?
,? @
cA B
.B C
NameC G
,G H
cI J
.J K
EmailK P
,P Q
cR S
.S T
	BirthDateT ]
)] ^
)^ _
;_ `
} 
} �
u/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/AutoMapper/DomainToViewModelMappingProfile.cs
	namespace 	
DDD
 
. 
Application 
. 

AutoMapper $
;$ %
public 
class +
DomainToViewModelMappingProfile ,
:- .
Profile/ 6
{		 
public

 
+
DomainToViewModelMappingProfile

 *
(

* +
)

+ ,
{ 
	CreateMap 
< 
Customer 
, 
CustomerViewModel -
>- .
(. /
)/ 0
;0 1
} 
} �
f/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Application/AutoMapper/AutoMapperConfig.cs
	namespace 	
DDD
 
. 
Application 
. 

AutoMapper $
;$ %
public 
class 
AutoMapperConfig 
{ 
public 

static 
Type 
[ 
] 
RegisterMappings )
() *
)* +
{ 
return 
new 
Type 
[ 
] 
{ 	
typeof 
( +
DomainToViewModelMappingProfile 2
)2 3
,3 4
typeof 
( +
ViewModelToDomainMappingProfile 2
)2 3
,3 4
} 	
;	 

} 
} 