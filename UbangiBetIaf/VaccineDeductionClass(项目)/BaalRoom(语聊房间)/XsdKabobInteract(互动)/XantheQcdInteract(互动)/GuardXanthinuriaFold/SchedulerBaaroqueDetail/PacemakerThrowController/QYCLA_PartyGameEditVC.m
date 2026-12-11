
#import "QYCLA_PartyGameEditVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_PartyGameEditVC ()

@property(nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_titleTextF;
@property(nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_contentTextV;
@end

@implementation QYCLA_PartyGameEditVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(save) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"保存"];
    if ([self.qyParm_requestKey isEqualToString:@"add"]){
        self.gk_navTitle = @"自定义";
    }else{
        self.gk_navTitle = @"编辑";
    }
    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelRegularFont(14);
    lab1.text = @"游戏名";
    [self.view addSubview:lab1];
    lab1.whc_TopSpace(kScaleWidth(12) + kNavigationBarHeight).whc_LeftSpace(kMargin16);
    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor222;
    lab2.font = kGlobelRegularFont(14);
    lab2.text = @"玩法说明";
    [self.view addSubview:lab2];
    UILabel *line = [UILabel new];
    line.backgroundColor = kBackgroundColor;
    [self.view addSubview:line];
    line.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), lab1).whc_RightSpace(0).whc_Height(1);
    lab2.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), line);

    
    QYCLA_PlaceholderTextView *text = [[QYCLA_PlaceholderTextView alloc] init];
    text.textContainerInset = UIEdgeInsetsMake(0.01, 0.01, 0.01, 0.01);
    text.placeholder = @"输入游戏名";
    text.maxNumberOfWords = 999;
    text.qyParm_placeholderColor = [[UIColor grayColor] colorWithAlphaComponent:0.7];
    text.showTips = false;
    text.font = kGlobelRegularFont(14);
    text.textColor = kTitleColor666;
    [self.view addSubview:text];
    self.qyParm_titleTextF = text;
    
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(0.01, 0.01, 0.01, 0.01);
    qyParm_signatureTV.placeholder = @"请输入话题内容";
    qyParm_signatureTV.qyParm_placeholderColor = [[UIColor grayColor] colorWithAlphaComponent:0.7];
    qyParm_signatureTV.maxNumberOfWords = 150;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.qyParm_tipsColor = kTitleColor999;
    qyParm_signatureTV.font = kGlobelRegularFont(14);
    qyParm_signatureTV.textColor = kTitleColor666;
    [self.view addSubview:qyParm_signatureTV];
    self.qyParm_contentTextV = qyParm_signatureTV;

    text.whc_LeftSpace(105).whc_RightSpace(kMargin16).whc_TopSpaceEqualViewOffset(lab1, 0).whc_Height(kScaleWidth(25));
    qyParm_signatureTV.whc_TopSpaceEqualViewOffset(lab2, 0).whc_LeftSpaceEqualView(text).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(180));
    
    
    text.text = self.title1;
    qyParm_signatureTV.text = self.title2;
}

- (void)save {
    if (self.qyParm_titleTextF.text.length == 0) {
        [self.qyParm_titleTextF becomeFirstResponder];
        return;
    }
    if (self.qyParm_titleTextF.text.length > 10) {
        [Toast showTipsViewWithString:@"游戏名不能多于10个字"];
        return;
    }
    if (self.qyParm_contentTextV.text.length <= 10) {
        [Toast showTipsViewWithString:@"玩法不能少于10个字"];
        [self.qyParm_contentTextV becomeFirstResponder];
        return;
    }

    NSDictionary *dic = @{@"room_id":self.roomId,self.qyParm_requestKey:self.gameId,kHMD("game_title"):self.qyParm_titleTextF.text,kHMD("game_rule"):self.qyParm_contentTextV.text};


    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/saveRoomGame") pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {

        if ([weakSelf.qyParm_requestKey isEqualToString:kHMD("add")]) {

            [Toast showTipsViewWithString:@"添加成功"];
        }else{
            [Toast showTipsViewWithString:@"保存成功"];
        }
        weakSelf.reloadData();
        [weakSelf.navigationController popViewControllerAnimated:true];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


@end
