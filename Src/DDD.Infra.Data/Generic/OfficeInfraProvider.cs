using System.ComponentModel;
using System.Data;
using DDD.Domain.Interfaces;
using DDD.Domain.Providers.Office;
using NPOI.SS.UserModel;
using NPOI.XSSF.UserModel;

namespace DDD.Infra.Data.Generic;

public class OfficeInfraProvider : IOfficeInfraProvider
{
    public DataTable ToDataTable<T>(IList<T> data)
    {
        PropertyDescriptorCollection properties = TypeDescriptor.GetProperties(typeof(T));
        DataTable table = new DataTable();
        foreach (PropertyDescriptor prop in properties)
        {
            table.Columns.Add(prop.Name, Nullable.GetUnderlyingType(prop.PropertyType) ?? prop.PropertyType);
        }

        foreach (T item in data)
        {
            DataRow row = table.NewRow();
            foreach (PropertyDescriptor prop in properties)
            {
                row[prop.Name] = prop.GetValue(item) ?? DBNull.Value;
            }
            table.Rows.Add(row);
        }

        return table;
    }

    public void CreateSheetFromDataTable(IWorkbook workbook, int dataTableIndex, DataTable dataTable, IList<ExcelFormat> formats)
    {
        var tableName = string.IsNullOrEmpty(dataTable.TableName) ? $"Sheet {dataTableIndex}" : dataTable.TableName;
        var sheet = (XSSFSheet)workbook.CreateSheet(tableName);
        var columnCount = dataTable.Columns.Count;
        var rowCount = dataTable.Rows.Count;

        IDataFormat format = workbook.CreateDataFormat();

        // Headers
        var headerRow = sheet.CreateRow(0);
        for (int colIndex = 0; colIndex < columnCount; colIndex++)
        {
            var col = dataTable.Columns[colIndex];
            var colFormat = formats.FirstOrDefault(f => f.ColId == col.ColumnName);

            if (colFormat != null && colFormat.IsHide) continue;

            var cell = headerRow.CreateCell(colIndex);
            cell.SetCellValue(colFormat?.ColName ?? col.ColumnName);
        }

        // Data
        for (int rowIndex = 0; rowIndex < rowCount; rowIndex++)
        {
            var dataRow = dataTable.Rows[rowIndex];
            var sheetRow = sheet.CreateRow(rowIndex + 1);

            for (int colIndex = 0; colIndex < columnCount; colIndex++)
            {
                var col = dataTable.Columns[colIndex];
                var value = dataRow[colIndex];
                if (value == DBNull.Value) continue;

                var cell = sheetRow.CreateCell(colIndex);

                if (col.DataType == typeof(string)) cell.SetCellValue(value.ToString());
                else if (col.DataType == typeof(int) || col.DataType == typeof(long) || col.DataType == typeof(short))
                    SetValueAndFormat(workbook, cell, Convert.ToInt32(value), format.GetFormat("0"));
                else if (col.DataType == typeof(double) || col.DataType == typeof(decimal))
                    SetValueAndFormat(workbook, cell, Convert.ToDouble(value), format.GetFormat("$#,##0.00"));
                else if (col.DataType == typeof(DateTime))
                    SetValueAndFormat(workbook, cell, Convert.ToDateTime(value), format.GetFormat("mm/dd/yyyy"));
            }
        }

        for (int colIndex = 0; colIndex < columnCount; colIndex++)
            sheet.AutoSizeColumn(colIndex);
    }

    private void SetValueAndFormat(IWorkbook workbook, ICell cell, int value, short formatId)
    {
        cell.SetCellValue(value);
        var style = workbook.CreateCellStyle();
        style.DataFormat = formatId;
        cell.CellStyle = style;
    }

    private void SetValueAndFormat(IWorkbook workbook, ICell cell, double value, short formatId)
    {
        cell.SetCellValue(value);
        var style = workbook.CreateCellStyle();
        style.DataFormat = formatId;
        cell.CellStyle = style;
    }

    private void SetValueAndFormat(IWorkbook workbook, ICell cell, DateTime value, short formatId)
    {
        cell.SetCellValue(value);
        var style = workbook.CreateCellStyle();
        style.DataFormat = formatId;
        cell.CellStyle = style;
    }

    public string ExportExcel(DataSet dataSet, IList<ExcelFormat> formats, string fileName)
    {
        using (var workbook = new XSSFWorkbook())
        {
            for (int i = 0; i < dataSet.Tables.Count; i++)
            {
                CreateSheetFromDataTable(workbook, i, dataSet.Tables[i], formats);
            }

            using (var stream = new MemoryStream())
            {
                workbook.Write(stream, true);
                // TODO: Upload file

                return string.Empty;
            }
        }
    }
}
