import { HmCommentItem, HmNavBar, HmReplyInput } from '../components';
import { ReplyItemModel } from '../models';
@Entry
@Component
struct CommentPage {
  @State currentComment: ReplyItemModel = new ReplyItemModel({
    id: 999,
    author: '小明',
    avatar: $r('app.media.h0'),
    likeNum: 10,
    likeFlag: false,
    time: '03-02',
    area: '北京',
    content: '自从我升级了鸿蒙系统，真的感觉手机的流畅度提升了不少。每次滑动屏幕和点击应用，都能感受到那种丝滑般的顺畅，真是太棒了！'
  })
  @State commentList: ReplyItemModel[] = [
    new ReplyItemModel({
      id: 1,
      avatar: $r('app.media.h1'),
      author: '小智',
      content: '鸿蒙系统的安全性也很高，让我在使用过程中感到非常安心。',
      time: '11-30',
      area: '海南',
      likeNum: 34,
      likeFlag: false
    }) ,
    new ReplyItemModel({
      id: 2,
      avatar: $r('app.media.h2'),
      author: '小红',
      content: '鸿蒙系统的多设备协同功能真的很强大，我可以同时连接多台设备。',
      time: '11-29',
      area: '北京',
      likeNum: 58,
      likeFlag: false
    }),
    new ReplyItemModel({
      id: 3,
      avatar: $r('app.media.h3'),
      author: '小丽',
      content: '我觉得鸿蒙系统在续航方面也很不错，电池的使用时间明显延长了。',
      time: '11-28',
      area: '上海',
      likeNum: 10,
      likeFlag: false
    }),
    new ReplyItemModel({
      id: 4,
      avatar: $r('app.media.h0'),
      author: '小刚',
      content: '这种既注重安全又兼顾性能的设计理念，让我对鸿蒙系统充满了信心。',
      time: '11-27',
      area: '河南',
      likeNum: 139,
      likeFlag: false
    }),
    new ReplyItemModel({
      id: 5,
      avatar: $r('app.media.h1'),
      author: '小霞',
      content: '鸿蒙系统是一款具有创新理念和广阔前景的操作系统，我期待着它在未来能够取得更大的突破和发展。',
      time: '11-27',
      area: '山西',
      likeNum: 29,
      likeFlag: false
    }),
    new ReplyItemModel({
      id: 6,
      avatar: $r('app.media.h2'),
      author: '小雨',
      content: '鸿蒙这种跨设备的协同体验让我感受到了前所未有的便捷和高效。',
      time: '11-26',
      area: '广东',
      likeNum: 100,
      likeFlag: false
    })
  ];
  scroller: Scroller = new Scroller();
  addComment(content: string) {
    this.commentList.unshift(new ReplyItemModel({
      id: Math.random(),
      avatar: $r('app.media.h3'),
      author: '小华',
      content,
      time: `${(new Date().getMonth() + 1).toString().padStart(2, '0')}-${new Date().getDate().toString().padStart(2,  '0')}`,
      area: '北京',
      likeNum: 0,
      likeFlag: false
    }));
    this.scroller.scrollEdge(Edge.Top);
  }
  build() {
    Column() {
      HmNavBar({ title: '评论回复'  })
      HmCommentItem({ item: this.currentComment })
      Divider()
        .strokeWidth(6)
      Row() {
        Text('评论数50')
      }
      .width('100%')
      .height(50)
      .padding({ left: 20 })
      .border({ color: '#f3f4f5', width: { bottom: 1 } })
      List({ scroller: this.scroller }) {
        ForEach(this.commentList, (item: ReplyItemModel) => {
          ListItem() {
            HmCommentItem({ item })
          }
        })
      }
      .layoutWeight(1)
      .width('100%')
      .height('100%')
      HmReplyInput({
        publishComment: (content: string) => {
          this.addComment(content);
        }
      })
    }
  }
}