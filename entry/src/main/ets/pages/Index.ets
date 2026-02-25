import router from '@ohos.router';

interface PageInfo {
  name: string;
  path: string;
  description: string;
}

@Entry
@Component
struct Index {
  private pages: PageInfo[] = [
    { name: 'If 条件渲染', path: 'pages/IfPage', description: '条件渲染示例' },
    { name: 'ForEach 循环', path: 'pages/ForEachPage', description: '列表循环渲染' },
    { name: 'Home 页面', path: 'pages/HomePage', description: '主页示例' },
    { name: 'Styles 样式', path: 'pages/StylesPage', description: '样式定义示例' },
    { name: 'Extend 扩展', path: 'pages/ExtendPage', description: '样式扩展示例' },
    { name: 'Builder 示例1', path: 'pages/BuilderPage1', description: 'Builder 基础用法' },
    { name: 'Builder 示例2', path: 'pages/BuilderPage2', description: 'Builder 高级用法' },
    { name: 'BuilderParam 示例1', path: 'pages/BuilderParam1', description: '带参数的 BuilderParam' },
    { name: 'BuilderParam 示例2', path: 'pages/BuilderParam2', description: '尾随闭包语法' },
    { name: 'BuilderParam 示例3', path: 'pages/BuilderParam3', description: '实际应用场景' },
    { name: 'Comment 页面', path: 'pages/CommentPage', description: '评论页面示例' }
  ];

  navigateToPage(path: string) {
    router.pushUrl({ url: path });
  }

  build() {
    Column() {
      Text('HarmonyOS 示例导航')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 20 })

      List({ space: 12 }) {
        ForEach(this.pages, (page: PageInfo) => {
          ListItem() {
            Row() {
              Column({ space: 4 }) {
                Text(page.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                Text(page.description)
                  .fontSize(14)
                  .fontColor('#999999')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('>')
                .fontSize(20)
                .fontColor('#cccccc')
            }
            .width('100%')
            .padding(16)
            .backgroundColor(Color.White)
            .borderRadius(12)
            .shadow({ radius: 4, color: '#10000000', offsetX: 0, offsetY: 2 })
            .onClick(() => {
              this.navigateToPage(page.path);
            })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}