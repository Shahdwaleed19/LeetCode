import pandas as pd

# pd.melt(
#     df,
#     id_vars=None,      # Columns to keep fixed as identifiers
#     value_vars=None,   # Columns to unpivot into rows (defaults to all non-id_vars)
#     var_name=None,     # Name for the new column holding old headers (default: 'variable')
#     value_name='value' # Name for the new column holding cell values (default: 'value')
# )

def meltTable(report: pd.DataFrame) -> pd.DataFrame:
    return report.melt(id_vars='product',
                        value_vars=['quarter_1','quarter_2','quarter_3','quarter_4'],
                        var_name ='quarter',
                        value_name='sales')
