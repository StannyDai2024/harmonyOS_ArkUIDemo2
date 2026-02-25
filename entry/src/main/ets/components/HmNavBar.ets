@Component
export struct HmNavBar {
  title: string = '标题';
  build() {
    Row() {
      // 返回键
      Row() {
        Image($r('sys.media.ohos_ic_compnent_titlebar_back_filled'))
          .fillColor('#999')
          .padding(4)
      }
      .width(30)
      .height(30)
      .borderRadius(15)
      .backgroundColor('#f4f4f4')
      .justifyContent(FlexAlign.Center)
      .margin({ left: 20 })
      // 标题
      Text(this.title)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .margin({ right: 50 })
    }
    .width('100%')
    .height(50)
    .border({ color: '#f4f5f6', width: { bottom: 1 } })
  }
}