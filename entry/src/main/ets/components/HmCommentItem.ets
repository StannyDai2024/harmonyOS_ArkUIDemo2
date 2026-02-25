import { ReplyItem, ReplyItemModel } from '../models';
@Component
export struct HmCommentItem {
  item: ReplyItemModel = new ReplyItemModel({} as ReplyItem);
  build() {
    Row({ space: 10 }) {
      // 头像
      Image(this.item.avatar)
        .width(40)
        .height(40)
        .borderRadius(20)
      // 内容区域
      Column({ space: 10 }) {
        // 作者
        Text(this.item.author)
          .fontColor('#303a43')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        // 评论内容
        Text(this.item.content)
          .fontColor('#2f3642')
          .lineHeight(22)
        // 评论底部信息
        Row() {
          // 发表时间 IP属地
          Text(`${this.item.time}  IP属地：${this.item.area}`)
            .fontColor('#aaa')
            .fontSize(12)
          // 点赞
          Row({ space: 4 }) {
            // 心形图标
            Image($r('app.media.ic_like'))
              .width(12)
              .height(12)
              .fillColor(this.item.likeFlag ? Color.Red : '#cacaca')
            // 点赞数
            Text(this.item.likeNum.toString())
              .fontColor(this.item.likeFlag ? Color.Red : '#cacaca')
              .fontSize(12)
          }
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width('100%')
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
    }
    .alignItems(VerticalAlign.Top)
    .padding(20)
    .width('100%')
  }
}