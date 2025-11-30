using System.Data;
using DDD.Domain.Interfaces;

namespace DDD.Domain.Providers.Office;

public class OfficeProvider : IOfficeProvider
{
    private readonly IOfficeInfraProvider _officeInfraProvider;

    public OfficeProvider(IOfficeInfraProvider officeInfraProvider)
    {
        _officeInfraProvider = officeInfraProvider;
    }

    public string ExportAndUploadExcel<T>(IList<T> data, IList<ExcelFormat> formats, string fileName)
    {
        var dt = _officeInfraProvider.ToDataTable<T>(data);
        var dataSet = new DataSet();
        dataSet.Tables.Add(dt);
        return _officeInfraProvider.ExportExcel(dataSet, formats, fileName);
    }
}
