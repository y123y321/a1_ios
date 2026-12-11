
#import "QYCLA_EditSayHiController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_EditSayHiCell.h"
#import "QYCLA_SayHiModel.h"
#import "QYCLA_SayhiAddContentView.h"
#import "QYCLA_EditVoiceSignatureController.h"
#import "QYCLA_CZHAvRelationTool.h"

#import "HWPanModal.h"

@interface QYCLA_EditSayHiController ()<UITableViewDelegate, UITableViewDataSource>

@property(nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *dataSourceArray1;
@property (nonatomic, strong) NSArray *dataSourceArray2;

@property(nonatomic, strong) NSIndexPath *playPath;

@property(nonatomic, strong) UISwitch *qyParm_switchBtn;
@end

@implementation QYCLA_EditSayHiController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"编辑打招呼";
    self.view.backgroundColor = kBackgroundColor;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    MJWeakSelf
    self.dataSourceArray1 = @[];
    self.dataSourceArray2 = @[];
    [self.tableView reloadData];
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_W_SAYHILISTUrl pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        weakSelf.dataSourceArray1 = [NSArray yy_modelArrayWithClass:[QYCLA_SayHiModel class] json:[responseObject[@"d"][kHMD("female_list")] yy_modelToJSONString]];


        weakSelf.dataSourceArray2 = [NSArray yy_modelArrayWithClass:[QYCLA_SayHiModel class] json:[responseObject[@"d"][kHMD("male_list")] yy_modelToJSONString]];


        [weakSelf qyFunc_pause];
        [weakSelf.tableView reloadData];
        
        if ([responseObject[@"d"][@"auto_chat_up_flg"] isEqualToString:@"Y"]) {
            weakSelf.qyParm_switchBtn.on = true;
        }else{
            weakSelf.qyParm_switchBtn.on = false;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)qyFunc_setUpView {
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [tableView registerClass:[QYCLA_EditSayHiCell class]
      forCellReuseIdentifier:kHMD("TTXQCLSA_EditSayHiCell")];
    [tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("UITableViewHeaderFooterView")];
    tableView.backgroundColor = kBackgroundColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    tableView.tableFooterView = [UIView new];

    
    UIView *headView = [UIView new];
    headView.size = CGSizeMake(kWidth, kScaleWidth(128));
    tableView.tableHeaderView = headView;
    
    
    UIView *cotnview = [UIView new];
    cotnview.backgroundColor = kWhiteColor;
    cotnview.layer.cornerRadius = kScaleWidth(12);
    [headView addSubview:cotnview];
    
    UILabel *lefLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [cotnview addSubview:lefLab];
    lefLab.text = @"自动打招呼语";
    
    UISwitch *qyParm_switchBtn = [[UISwitch alloc] init];
    qyParm_switchBtn.size = CGSizeMake(51, 31);
    qyParm_switchBtn.onTintColor = kGreenColor;
    qyParm_switchBtn.tintColor = kColor(0xf0f0f0);
    self.qyParm_switchBtn = qyParm_switchBtn;
    [qyParm_switchBtn addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    
    
    [cotnview addSubview:qyParm_switchBtn];
    cotnview.whc_Size(kScaleWidth(343), kScaleWidth(62)).whc_CenterX(0).whc_TopSpace(kScaleWidth(8));
    qyParm_switchBtn.whc_RightSpace(kMargin16).whc_CenterY(0);
    lefLab.whc_LeftSpace(kMargin16).whc_CenterY(0);

    UILabel *botlab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    botlab.numberOfLines = 2;
    botlab.text = @"开启后将自动给新用户随机发送已配置好的打招呼语，用户回复后展示在私聊列表";
    [headView addSubview:botlab];
    botlab.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(8), cotnview).whc_RightSpace(kMargin16).whc_HeightAuto();
    

}
- (void)switchAction:(UISwitch *) s1 {
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOUserUpdateInfo pamameters:@{@"auto_chat_up_flg":s1.on?@"Y":@"N"} qySucHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
 }





- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    
    return 2;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return MIN(self.dataSourceArray1.count+1, 6);
    }else{
        return MIN(self.dataSourceArray2.count+1, 6);
    }
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_EditSayHiCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("TTXQCLSA_EditSayHiCell")];

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    if (indexPath.row > 4) {
        cell.isLast = true;
    }else{
        cell.isLast = false;
    }
    if (indexPath.section == 0) {
        if (indexPath.row >= self.dataSourceArray1.count) {
            [cell fnsetdataModel:nil];
        }else{
            [cell fnsetdataModel:self.dataSourceArray1[indexPath.row]];
        }
    }else{
        if (indexPath.row >= self.dataSourceArray2.count) {
            [cell fnsetdataModel:nil];
        }else{
            [cell fnsetdataModel:self.dataSourceArray2[indexPath.row]];
        }
    }

    MJWeakSelf
    [cell setLeftBlock:^{
        [weakSelf leftClick:indexPath];
    }];
    [cell setCenterBlock:^{
        [weakSelf centerClick:indexPath];
    }];
    
    
    return cell;
}

- (void)leftClick:(NSIndexPath *)indexp {
    if (indexp.row > 4) {
        return;
    }
    QYCLA_SayHiModel *model;
    if (indexp.section == 0) {
        if (indexp.row > self.dataSourceArray1.count) {
            return;
        }
        model = self.dataSourceArray1[indexp.row];
    }else{
        if (indexp.row > self.dataSourceArray2.count) {
            return;
        }
        model = self.dataSourceArray2[indexp.row];
    }
    if ([model.status isEqualToString:@"1"]) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定删除该条打招呼吗？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
                    [self requsetOpe:@{kHMD("action_category"):kHMD("delete"),

                                        @"say_hi_id":model.say_hi_id}];
        }];
    }
}


- (void)centerClick:(NSIndexPath *)indexp {
    if (indexp.row > 4) {
        return;
    }
    BOOL showAdd = false;
    if (indexp.section == 0) {
        if (indexp.row >= self.dataSourceArray1.count) {
            showAdd = true;
        }
    }else{
        if (indexp.row >= self.dataSourceArray2.count) {
            showAdd = true;
        }
    }

    if (showAdd) {
        MJWeakSelf
        [QYCLA_YZEGlobalTool qyFunc_showSheet:@[@"文字",@"语音"] blockArray:@[^{[weakSelf clickTitle:indexp.section == 0];},^{[weakSelf clickVoice:indexp.section == 0];}]];
    }else{
        QYCLA_SayHiModel *model;
        if (indexp.section == 0) {
            model = self.dataSourceArray1[indexp.row];
        }else{
            model = self.dataSourceArray2[indexp.row];
        }
        if ([model.category isEqualToString:@"1"]) {

            if (self.playPath == nil) {
            }else{
                if (self.playPath == indexp) {
                    [self qyFunc_pause];
                    return;
                }else{
                    [self qyFunc_pause];
                }
            }
            self.playPath = indexp;
            QYCLA_EditSayHiCell *cell = [self.tableView cellForRowAtIndexPath:indexp];
            [cell.voiceImg startAnimating];
            dispatch_async(dispatch_get_global_queue(0, 0), ^{
               kWeakObj(self);
               [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:model.content qyParm_finishPlayingHandler:^{
                   kStrongObj(self);
                   [self qyFunc_pause];
               }];
           });
        }
    }
}

- (void)qyFunc_pause {
    QYCLA_EditSayHiCell *cell = [self.tableView cellForRowAtIndexPath:self.playPath];
    [cell.voiceImg setCurrentAnimatedImageIndex:0];
    [cell.voiceImg stopAnimating];
    self.playPath = nil;
    [QYCLA_CZHAvRelationTool czh_stopAudio];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self qyFunc_pause];
}


- (void)clickVoice:(BOOL)isMale {
    QYCLA_EditVoiceSignatureController *vc = [QYCLA_EditVoiceSignatureController new];
    vc.type = YZEEditVoiceSignatureControllerTypeSayhi;
    MJWeakSelf
    vc.qyParm_voiceSkillHandler = ^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
        [self requsetOpe:@{kHMD("action_category"):kHMD("add"),

                           @"content":qyParm_urlString,
                           @"category":@"voice",
                           @"duration":@(qyParm_recordDuration).stringValue,
                           @"gender":isMale?@"female":@"male"
        }];
    };

    [self presentPanModal:vc];
}

- (void)clickTitle:(BOOL)isMale {
    QYCLA_SayhiAddContentView *qyParm_editView = [QYCLA_SayhiAddContentView new];
    [qyParm_editView setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
        [self requsetOpe:@{kHMD("action_category"):kHMD("add"),

                           @"content":qyParm_str,
                           @"category":@"word",
                           @"gender":isMale?@"female":@"male"
        }];
    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:qyParm_editView];
}


- (void)requsetOpe:(NSDictionary *)dic {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_W_SAYHIOPUrl pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf qyFunc_getData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [QYCLA_EditSayHiCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return kScaleWidth(48);
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("UITableViewHeaderFooterView")];


    if ([view viewWithTag:99]==nil) {
        [view.contentView setBackgroundColor:kBackgroundColor];
        UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(kScaleWidth(12), kScaleWidth(12), 0, 0);
            corner.fillColor = kWhiteColor;
        } size:CGSizeMake(kWidth - kMargin16*2, kScaleWidth(48))]];
        [view.contentView addSubview:img];
        img.whc_CenterX(0).whc_TopSpace(0);
        UILabel *label = [[UILabel alloc] init];
        label.font = kGlobelMediumFont(14);
        label.textColor = kTitleColor666;
        label.tag = 99;
        [view.contentView addSubview:label];
        label.whc_LeftSpace(kMargin15+kMargin16).whc_RightSpace(kMargin15).whc_CenterY(0);
        
        
        UIView *linewview = [UIView new];
        linewview.backgroundColor = kLineColor;
        [view.contentView addSubview:linewview];
        linewview.whc_CenterX(0).whc_Size(kScaleWidth(311), 0.5).whc_BottomSpace(0);
    }
    
    UILabel *lab = (UILabel *)[view viewWithTag:99];
    lab.text = section == 0?@"发给小姐姐的":@"发给小哥哥的";
    return view;
}





- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat radius = kScaleWidth(12);
         cell.backgroundColor = UIColor.clearColor;
         CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
         CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
         CGRect bounds = CGRectInset(cell.bounds, 0, 0);
    bounds.origin.x = kMargin16;
    bounds.size.width -= kMargin16*2;
         NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
         UIBezierPath *bezierPath = nil;
      if (rowNum == 1) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                   cornerRadii:CGSizeMake(radius, radius)];
      } else {
          if (indexPath.row == 0) {
              bezierPath = [UIBezierPath bezierPathWithRect:bounds];
          } else if (indexPath.row == rowNum - 1) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
          } else {
              bezierPath = [UIBezierPath bezierPathWithRect:bounds];
          }
      }
      normalLayer.path = bezierPath.CGPath;
      selectLayer.path = bezierPath.CGPath;
      
      
      UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
      normalLayer.fillColor = [UIColor whiteColor].CGColor;
      [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = [UIColor clearColor];
      cell.backgroundView = nomarBgView;
      
}


@end
