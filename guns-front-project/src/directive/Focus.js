/**
 * 内容区card自动铺满
 * @param app
 */
export default(app) => {
  app.directive('focus', {
    mounted(el) {
      el.focus()
    }
  })
}
