
#import "QYCLA_LiveCreateMusicView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_LiveCreateMusicCell.h"

#import "LEEAlert.h"
#import "QYCLA_HmHTTPConnection.h"
#import "QYCLA_HmTool.h"
#import <HTTPServer.h>
#import "QYCLA_AddMusicShowView.h"
#import "QYCLA_CZHFileTool.h"

#import "UIScrollView+EmptyDataSet.h"


@interface QYCLA_LiveCreateMusicView()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>{
    HTTPServer *qyParm_httpServer;
}

@property(nonatomic, weak) UITableView *qyParm_musicTable;
@property(nonatomic, weak) UILabel *qyParm_countLab;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, assign) NSInteger selectIndex;
@end

@implementation QYCLA_LiveCreateMusicView


- (void)addRouter {
    MJWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("local_sever_delete/:music_path") toHandler:^(NSDictionary *routerParameters) {

        NSString *path = routerParameters[kHMD("music_path")];

        __block NSInteger index = -1;
        [weakSelf.dataSourceArray enumerateObjectsUsingBlock:^(QYCLA_AddMusicModel *  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj.musicPath isEqualToString:path]) {
                index = idx;
                *stop = true;
            }
        }];
        NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
        NSString *filePath = [uploadDirPath stringByAppendingPathComponent:path];
        [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:filePath];
        if (index >= 0) {
            QYCLA_AddMusicModel *model = weakSelf.dataSourceArray[index];
            model.isAdd = NO;
            [weakSelf.dataSourceArray removeObject:model];
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.qyParm_countLab.text = [NSString stringWithFormat:@"共%lu首",(unsigned long)weakSelf.dataSourceArray.count];
                [weakSelf.qyParm_musicTable reloadData];
            });
            [QYCLA_UserDefaults qyFunc_storeMusicList:weakSelf.dataSourceArray];
            
          }
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("local_sever_add") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_getData];
    }];
}


- (void)qyFunc_getData {
    [self addRouter];
    [self.dataSourceArray removeAllObjects];
    NSArray *array = [QYCLA_UserDefaults qyFunc_getMusicList];
    [self.dataSourceArray addObjectsFromArray:array];
    MJWeakSelf
    dispatch_async(dispatch_get_main_queue(), ^{
        weakSelf.qyParm_countLab.text = [NSString stringWithFormat:@"共%lu首",(unsigned long)weakSelf.dataSourceArray.count];
        [weakSelf.qyParm_musicTable reloadData];
    });
}


- (void)setReqParm:(NSString *)qyParm_parm{
    self.qyParm_parm = qyParm_parm;
    for (QYCLA_AddMusicModel* model in self.dataSourceArray) {
        model.liveIsSelect = false;
        if ([model.musicName isEqualToString:qyParm_parm]) {
            model.liveIsSelect = true;
            break;
        }
    }
    [self.qyParm_musicTable reloadData];
}

- (void)touchSave {
    if (self.selectIndex != -1) {
        QYCLA_AddMusicModel *model = self.dataSourceArray[self.selectIndex];
        if (self.clickSure2) {
            self.clickSure2(model.musicName,model.musicPath);
        }
    }
    [self qyFunc_hideView];
}


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    self.selectIndex = -1;

    [self qyFunc_setTitle:@"我的音乐"];
    
    [self.qyParm_closeButton setImage:nil forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitle:@"取消" forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self.qyParm_closeButton.titleLabel setFont:kGlobelRegularFont(14)];

    UIButton *saveBtn = [UIButton new];
    [saveBtn setTitle:@"确定" forState:UIControlStateNormal];
    [saveBtn setTitleColor:kThemeColor forState:UIControlStateNormal];
    [saveBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [self.containerView addSubview:saveBtn];
    saveBtn.whc_SizeEqualView(self.qyParm_closeButton).whc_RightSpace(kMargin16).whc_CenterYToView(0, self.titleLabel);
    [saveBtn addTarget:self action:@selector(touchSave) forControlEvents:UIControlEventTouchUpInside];

    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(260) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    
    
    UIButton *but = [QYCLA_YZEGlobalTool qyFunc_createCustomButton:@"添加音乐" font:kGlobelRegularFont(12) color:kThemeColor];
    [self.containerView addSubview:but];
    kCornerViewBorderRadius(but, 12, 1, kThemeColor);
    but.whc_TopSpaceToView(kMargin16, saveBtn).whc_RightSpace(kMargin16).whc_Size(kScaleWidth(64), 24);
    [but addTarget:self action:@selector(touchAdd) forControlEvents:UIControlEventTouchUpInside];
    
    
    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor999;
    lab.font = kGlobelRegularFont(14);
    self.qyParm_countLab = lab;
    [self.containerView addSubview:lab];
    lab.whc_LeftSpace(kMargin16).whc_CenterYToView(0, but);

    
    UITableView *table = [UITableView new];
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.showsVerticalScrollIndicator = false;
    table.dataSource = self;
    table.delegate = self;
    table.emptyDataSetSource = self;
    [table registerClass:[QYCLA_LiveCreateMusicCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_LiveCreateMusicCell")];


    [self.containerView insertSubview:table belowSubview:self.shadowView];
    self.qyParm_musicTable = table;
    [self qyFunc_getData];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_LiveCreateMusicCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_LiveCreateMusicCell")];


    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    cell.qyParm_musicNameLabel.text = model.musicName;
    cell.addButton.selected = model.liveIsSelect;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    for (QYCLA_AddMusicModel *model in self.dataSourceArray) {
        model.liveIsSelect = false;
    }
    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    model.liveIsSelect = true;
    [self.qyParm_musicTable reloadData];
    self.selectIndex = indexPath.row;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 50;
}




- (void)touchAdd {
    [self initServer];
}

- (void)initServer {
    qyParm_httpServer = [[HTTPServer alloc] init];
    [qyParm_httpServer setType:kHMD("_http._tcp.")];

    NSString *webPath = [[NSBundle mainBundle] resourcePath];
    [qyParm_httpServer setDocumentRoot:webPath];
    [qyParm_httpServer setConnectionClass:[QYCLA_HmHTTPConnection class]];
    [qyParm_httpServer setPort:80];
    NSError *error;
    if ([qyParm_httpServer start:&error]) {
        kLog(@"IP: %@:%hu", [QYCLA_HmTool getIPAddress:YES], [qyParm_httpServer listeningPort]);
        [self showMusicView];
    }else {
        [Toast showTipsViewWithString:@"网络连接失败，请检查您的网络"];
    }
}

- (void)showMusicView {
    QYCLA_AddMusicShowView *show = [[QYCLA_AddMusicShowView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(290), kScaleWidth(360))];
    
    show.qyParm_ipAddress = [QYCLA_HmTool getIPAddress:YES];
    
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(show)
    .LeeMaxWidth(show.width)
    .LeeClickBackgroundClose(false)
    .LeeCloseComplete(^{
        [self->qyParm_httpServer stop];
    })
    .LeeShow();
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat closeButtonW = kScaleWidth(55);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = kMargin16;
    CGFloat closeButtonY = (self.titleLabel.height - closeButtonH) * 0.5 + self.titleLabel.mj_y;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);

    
    CGFloat webX = 0;
    CGFloat webY = TITLE_HEIGHT + 30 +kMargin16;
    CGFloat webH = self.containerView.height - kSafeAreaBottomHeight -webY-5;
    CGFloat webW = self.containerView.width - webX * 2;
    self.qyParm_musicTable.frame = CGRectMake(webX, webY, webW, webH);
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}



- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"列表空空如也，去添加音乐吧～";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

@end
