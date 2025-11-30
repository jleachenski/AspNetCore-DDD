using System.Data;
using DDD.Domain.Providers.Office;
using NPOI.SS.UserModel;

namespace DDD.Domain.Interfaces;

public interface IOfficeInfraProvider
{
    DataTable ToDataTable<T>(IList<T> data);
    void CreateSheetFromDataTable(IWorkbook workbook, int dataTableIndex, DataTable dataTable, IList<ExcelFormat> formats);
    string ExportExcel(DataSet dataSet, IList<ExcelFormat> formats, string fileName);
}
