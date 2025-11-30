�4
p/home/j/Writing/Survey refatoração/AspNetCore-DDD/Src/DDD.Infra.CrossCutting.IoC/NativeInjectorBootStrapper.cs
	namespace   	
DDD  
 
.   
Infra   
.   
CrossCutting    
.    !
IoC  ! $
;  $ %
public"" 
class"" &
NativeInjectorBootStrapper"" '
{## 
public$$ 

static$$ 
void$$ 
RegisterServices$$ '
($$' (
IServiceCollection$$( :
services$$; C
)$$C D
{%% 
services'' 
.'' "
AddHttpContextAccessor'' '
(''' (
)''( )
;'') *
services,, 
.,, 
	AddScoped,, 
<,, 
IMediatorHandler,, +
,,,+ ,
InMemoryBus,,- 8
>,,8 9
(,,9 :
),,: ;
;,,; <
services// 
.// 
AddSingleton// 
<// !
IAuthorizationHandler// 3
,//3 4$
ClaimsRequirementHandler//5 M
>//M N
(//N O
)//O P
;//P Q
services22 
.22 
	AddScoped22 
<22 
ICustomerAppService22 .
,22. /
CustomerAppService220 B
>22B C
(22C D
)22D E
;22E F
services55 
.55 
	AddScoped55 
<55 
IOfficeProvider55 *
,55* +
OfficeProvider55, :
>55: ;
(55; <
)55< =
;55= >
services66 
.66 
	AddScoped66 
<66  
IOfficeInfraProvider66 /
,66/ 0
OfficeInfraProvider661 D
>66D E
(66E F
)66F G
;66G H
services99 
.99 
	AddScoped99 
<99  
INotificationHandler99 /
<99/ 0
DomainNotification990 B
>99B C
,99C D%
DomainNotificationHandler99E ^
>99^ _
(99_ `
)99` a
;99a b
services:: 
.:: 
	AddScoped:: 
<::  
INotificationHandler:: /
<::/ 0#
CustomerRegisteredEvent::0 G
>::G H
,::H I 
CustomerEventHandler::J ^
>::^ _
(::_ `
)::` a
;::a b
services;; 
.;; 
	AddScoped;; 
<;;  
INotificationHandler;; /
<;;/ 0 
CustomerUpdatedEvent;;0 D
>;;D E
,;;E F 
CustomerEventHandler;;G [
>;;[ \
(;;\ ]
);;] ^
;;;^ _
services<< 
.<< 
	AddScoped<< 
<<<  
INotificationHandler<< /
<<</ 0 
CustomerRemovedEvent<<0 D
><<D E
,<<E F 
CustomerEventHandler<<G [
><<[ \
(<<\ ]
)<<] ^
;<<^ _
services?? 
.?? 
	AddScoped?? 
<?? 
IRequestHandler?? *
<??* +&
RegisterNewCustomerCommand??+ E
,??E F
bool??G K
>??K L
,??L M"
CustomerCommandHandler??N d
>??d e
(??e f
)??f g
;??g h
services@@ 
.@@ 
	AddScoped@@ 
<@@ 
IRequestHandler@@ *
<@@* +!
UpdateCustomerCommand@@+ @
,@@@ A
bool@@B F
>@@F G
,@@G H"
CustomerCommandHandler@@I _
>@@_ `
(@@` a
)@@a b
;@@b c
servicesAA 
.AA 
	AddScopedAA 
<AA 
IRequestHandlerAA *
<AA* +!
RemoveCustomerCommandAA+ @
,AA@ A
boolAAB F
>AAF G
,AAG H"
CustomerCommandHandlerAAI _
>AA_ `
(AA` a
)AAa b
;AAb c
servicesDD 
.DD 
	AddScopedDD 
<DD 
IHttpProviderDD (
,DD( )
HttpProviderDD* 6
>DD6 7
(DD7 8
)DD8 9
;DD9 :
servicesEE 
.EE 
	AddScopedEE 
<EE 
IMailProviderEE (
,EE( )
MailProviderEE* 6
>EE6 7
(EE7 8
)EE8 9
;EE9 :
servicesFF 
.FF 
	AddScopedFF 
<FF !
INotificationProviderFF 0
,FF0 1 
NotificationProviderFF2 F
>FFF G
(FFG H
)FFH I
;FFI J
servicesGG 
.GG 
	AddScopedGG 
<GG 
IWebhookProviderGG +
,GG+ ,
WebhookProviderGG- <
>GG< =
(GG= >
)GG> ?
;GG? @
servicesHH 
.HH 
	AddScopedHH 
<HH 
ICronProviderHH (
,HH( )
CronProviderHH* 6
>HH6 7
(HH7 8
)HH8 9
;HH9 :
servicesII 
.II 
	AddScopedII 
<II 
IOfficeProviderII *
,II* +
OfficeProviderII, :
>II: ;
(II; <
)II< =
;II= >
servicesLL 
.LL 
	AddScopedLL 
<LL 
ICustomerRepositoryLL .
,LL. /
CustomerRepositoryLL0 B
>LLB C
(LLC D
)LLD E
;LLE F
servicesMM 
.MM 
	AddScopedMM 
<MM 
IUnitOfWorkMM &
,MM& '

UnitOfWorkMM( 2
>MM2 3
(MM3 4
)MM4 5
;MM5 6
servicesPP 
.PP 
	AddScopedPP 
<PP !
IEventStoreRepositoryPP 0
,PP0 1#
EventStoreSqlRepositoryPP2 I
>PPI J
(PPJ K
)PPK L
;PPL M
servicesQQ 
.QQ 
	AddScopedQQ 
<QQ 
IEventStoreQQ &
,QQ& '
SqlEventStoreQQ( 5
>QQ5 6
(QQ6 7
)QQ7 8
;QQ8 9
servicesTT 
.TT 
AddTransientTT 
<TT 
IEmailSenderTT *
,TT* +"
AuthEmailMessageSenderTT, B
>TTB C
(TTC D
)TTD E
;TTE F
servicesUU 
.UU 
AddTransientUU 
<UU 

ISmsSenderUU (
,UU( ) 
AuthSMSMessageSenderUU* >
>UU> ?
(UU? @
)UU@ A
;UUA B
servicesXX 
.XX 
	AddScopedXX 
<XX 
IUserXX  
,XX  !

AspNetUserXX" ,
>XX, -
(XX- .
)XX. /
;XX/ 0
servicesYY 
.YY 
AddSingletonYY 
<YY 
IJwtFactoryYY )
,YY) *

JwtFactoryYY+ 5
>YY5 6
(YY6 7
)YY7 8
;YY8 9
}ZZ 
}[[ 