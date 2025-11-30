using NetArchTest.Rules;
using Xunit;
using DDD.Domain;

namespace DDD.Application.UnitTests.Services
{
    public class ArchTest
    {
        [Fact]
        public void Domain_Should_Not_Depend_On_Infrastructure_Or_ORM()
        {
            var result = Types
                .InAssembly(typeof(DomainAssemblyReference).Assembly)
                .That()
                .ResideInNamespaceMatching("DDD\\.Domain(\\..*)?$")
                .ShouldNot()
                .HaveDependencyOnAny(
                    "Microsoft.EntityFrameworkCore",
                    "System.Data",
                    "Dapper",
                    "DDD.Infra",
                    "DDD.Infra.Data",
                    "DDD.Infra.CrossCutting"
                )
                .GetResult();
            
            if (!result.IsSuccessful)
            {
                Console.WriteLine("Classes do domínio que violam a regra:");
                foreach (var type in result.FailingTypes)
                {
                    Console.WriteLine($"- {type.FullName}");
                }
            }

            Assert.True(
                result.IsSuccessful,
                "Violação detectada: classes do domínio dependem de infraestrutura ou ORM."
            );
        }
    }
}
