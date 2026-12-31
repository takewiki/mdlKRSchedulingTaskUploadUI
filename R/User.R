#' 人员上传任务生成生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' UserUI()
UserUI <- function(tabTitle ='人员上传',
                         colTitles =c('操作区域','操作区域','显示区域'),
                         widthRates =c(6,6,12),
                         func_left = UserUI_left,
                         func_right =UserUI_right,
                         func_bottom = UserUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserUI_left()
UserUI_left <- function() {
  res <- tagList(

    tsui::uiTemplate(templateName = '人员模板'),

    tsui::mdl_file(id = 'text_file_User_upload',label ='请上传文件'),

    shiny::actionButton(inputId = 'btn_User_upload',label = '上传')
  )

  return(res)


}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserUI_bottom()
UserUI_right <- function() {
  res <- tagList(


    tsui::mdl_text2(id ='text_file_User_FBillNo' ,label = '工号',value = 'DKR-00645'),

    shiny::actionButton(inputId = 'btn_User_view',label = '查看'),

    tsui::mdl_download_button(id = 'dl_User_download',label = '下载')



  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserUI_bottom()
UserUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'User_resultView',label ='结果显示' ))

  )
  return(res)

}
