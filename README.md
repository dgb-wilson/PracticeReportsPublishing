# PracticeReportsPublishing
Using the officeR package to interface Microsoft PowerPoint and R to generate a report for every practice, placing the charts and textboxes in the correct place

## Overview

This pipeline can be executed end to end from the main.R script. Make sure to clone the repo in the same directory as PracticeReportsCharts in order for the paths to the charts and textfiles to work.

If you do not wish to make changes to the reports. You only need to run main.R

### Making changes to the reports

The reports are built off a skeleton file PracticeReportTemplate.pptx that uses slide masters to outline each page. The charts and textfiles can be placed using placeholders.
Tip: alt + f10 opens up a placeholder navigation bar you can use to easily rename your placeholders to describe what will go in them.

+ Moving content around on the same page
  + This requires no interference with the pipeline, other than replacing the template PowerPoint file with the new one.
+ Moving content between pages
  + You will need to open the ReportElements.xlsx spreadsheet and update the <b>master_name</b> variable in the relevant sheets
+ Adding a new page
  + Requires creating a new slide master in the template file and updating the ReportElements.xlsx
  + Add a new slide master in the Masters sheet
  + Add rows to Charts for each chart on the new page
  + Add rows to Texts for each textbox, you can also choose alignment, font, size and colour of the text.

Tip: In ReportElements you can turn pages off with ACTIVE variable. This is useful when troubleshooting a single page rather than generate the entire report.

