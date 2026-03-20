/*====================================================
  Macro  : m_subset
  Purpose: Subset a dataset by a WHERE expression
  Params : DS    — input dataset (two-part name)
           WHERE — WHERE clause (no WHERE keyword)
           OUT   — output dataset name (default: work.subset)
  Author : Programmer A
  Date   : &sysdate9
====================================================*/
%macro m_subset(ds=, where=, out=work.subset);
  data &out;
    set &ds;
    where &where;
  run;
%mend m_subset;
