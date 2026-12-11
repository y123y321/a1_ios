
#import "QYCLA_AddMusicController.h"
#import "QYCLA_AddMusicCell.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_AddMusicDirectionController.h"


#import "LEEAlert.h"
#import "QYCLA_HmHTTPConnection.h"
#import "QYCLA_HmTool.h"
#import <HTTPServer.h>
#import "QYCLA_AddMusicShowView.h"



@interface QYCLA_AddMusicController ()<UITableViewDataSource, UITableViewDelegate>{
    HTTPServer *qyParm_httpServer;
}

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) BOOL needUpdate;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_itunesButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_localButton;
@end

@implementation QYCLA_AddMusicController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"添加音乐";
    
    [self qyFunc_setUpView];
    
    [self qyFunc_isSync:NO];
    
    [self eiliao_setUpNavigationBar];

    [self addRouter];
}

- (void)eiliao_setUpNavigationBar {
 
    UIBarButtonItem *syncItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_sync) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"同步"];
    self.gk_navRightBarButtonItem = syncItem;
    
}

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
        
        [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:path];
        if (index >= 0) {
            QYCLA_AddMusicModel *model = self.dataSourceArray[index];
            model.isAdd = NO;
            [weakSelf.dataSourceArray removeObject:model];
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.tableView reloadData];
            });

            
            [QYCLA_UserDefaults qyFunc_storeMusicList:weakSelf.dataSourceArray];
            
            [weakSelf deleteAddList:path];
            if (weakSelf.qyParm_updateHandler) {
                weakSelf.qyParm_updateHandler(model);
            }
          }
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("local_sever_add") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_getData];

        QYCLA_AddMusicModel *model = [QYCLA_UserDefaults qyFunc_getMusicList].firstObject;
        if (weakSelf.qyParm_updateHandler) {
            weakSelf.qyParm_updateHandler(model);
        }
    }];
}

- (void)qyFunc_sync {
    
    [self qyFunc_isSync:YES];
    
}


- (void)qyFunc_isSync:(BOOL)status {
    
    NSFileManager *manager = [NSFileManager defaultManager];
    NSString *docDir = [NSString qyFunc_getDocumentPath];
    NSArray *docArray = [manager contentsOfDirectoryAtPath:docDir error:nil];
    
    NSMutableArray *musicArray = [NSMutableArray array];
    
    NSMutableArray <QYCLA_AddMusicModel *>*totalListArray = [NSMutableArray arrayWithArray:[QYCLA_UserDefaults qyFunc_getMusicList]];
    
    for (NSString *path in docArray) {
        
        NSString *ext = path.pathExtension;
        ext = [ext lowercaseString];
        
        if ([ext isEqualToString:@"mp3"] || [ext isEqualToString:kHMD("wav")] || [ext isEqualToString:kHMD("flac")]) {


            BOOL qyParm_isExist  = NO;
            for (QYCLA_AddMusicModel *musicModel in totalListArray) {
                
                kLog(@"---本地列表%@---文件夹%@", [musicModel.musicPath lastPathComponent], path);
                
                if ([[musicModel.musicPath lastPathComponent] isEqualToString:path]) {
                    qyParm_isExist = YES;
                    break;
                }
            }
            
            
            if (qyParm_isExist == NO) {
                NSString *musicName = [path stringByReplacingOccurrencesOfString:[NSString stringWithFormat:@".%@", ext] withString:@""];
                
                NSString *localMusicPath = [docDir stringByAppendingPathComponent:path];
                
                QYCLA_AddMusicModel *model = [[QYCLA_AddMusicModel alloc] init];
                model.musicName = musicName;
                model.musicPath = localMusicPath;
                model.size = [[NSNumber numberWithLong:[[manager attributesOfItemAtPath:model.musicPath error:nil] fileSize]] integerValue];

                [musicArray addObject:model];
            }
        }
    }
    
    if (musicArray.count > 0) {
        [totalListArray insertObjects:musicArray atIndex:0];
        
        [QYCLA_UserDefaults qyFunc_storeMusicList:totalListArray];
        
    } else {

        if (status == YES) {
            [Toast showTipsViewWithString:@"没有更多音乐需要同步"];
        }
        
    }
    
    [self qyFunc_getData];
    
}


- (void)qyFunc_setUpView {
    
    QYCLA_GradientButton *qyParm_itunesButton = [[QYCLA_GradientButton alloc] init];
    qyParm_itunesButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_itunesButton.qyParm_gradientColorArrays = @[kColor(0xE9B3FD), kColor(0xC89DFD)];
    [qyParm_itunesButton setTitle:@"iTunes传输音乐" forState:UIControlStateNormal];
    [qyParm_itunesButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_itunesButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("iTunes_connect")] forState:UIControlStateNormal];

    [qyParm_itunesButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("iTunes_connect")] forState:UIControlStateHighlighted];

    [qyParm_itunesButton setImageEdgeInsets:UIEdgeInsetsMake(0, -kScaleWidth(5), 0, 0)];
    [qyParm_itunesButton setTitleEdgeInsets:UIEdgeInsetsMake(0, kScaleWidth(5), 0, 0)];
    qyParm_itunesButton.titleLabel.font = kGlobelMediumFont(14);
    [qyParm_itunesButton addTarget:self action:@selector(qyFunc_itunes) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_itunesButton];
    self.qyParm_itunesButton = qyParm_itunesButton;
    
    QYCLA_GradientButton *locButton = [[QYCLA_GradientButton alloc] init];
    locButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    locButton.qyParm_gradientColorArrays = @[kColor(0xE9B3FD), kColor(0xC89DFD)];
    [locButton setTitle:@"本地网络传输音乐" forState:UIControlStateNormal];
    [locButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [locButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("iTunes_com")] forState:UIControlStateNormal];

    [locButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("iTunes_com")] forState:UIControlStateHighlighted];

    [locButton setImageEdgeInsets:UIEdgeInsetsMake(0, -kScaleWidth(5), 0, 0)];
    [locButton setTitleEdgeInsets:UIEdgeInsetsMake(0, kScaleWidth(5), 0, 0)];
    locButton.titleLabel.font = kGlobelMediumFont(14);
    [locButton addTarget:self action:@selector(qyFunc_local) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:locButton];
    self.qyParm_localButton = locButton;

    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = kScaleWidth(57);
    tableView.separatorColor = kLineAlphaColor(0.5);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
}

- (void)qyFunc_getData {
    

    
    [self.dataSourceArray removeAllObjects];
    
    NSArray *array = [QYCLA_UserDefaults qyFunc_getMusicList];
    
    [self.dataSourceArray addObjectsFromArray:array];
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tableView reloadData];
    });
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_AddMusicCell *cell = [QYCLA_AddMusicCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    kWeakObj(self);
    
    cell.qyParm_addMusicHandler = ^{
        kStrongObj(self);
        
        [self qyFunc_addMusicWithIndexPath:indexPath];
        
    };
    
    return cell;
}

- (void)qyFunc_addMusicWithIndexPath:(NSIndexPath *)indexPath {
    

    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    
    model.isAdd = !model.isAdd;
    
   
    [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];

    NSArray *array = [QYCLA_UserDefaults qyFunc_getAddedMusicList];

    NSMutableArray <QYCLA_AddMusicModel *>*addList = [array mutableCopy];
 

    if (model.isAdd == YES) {
        
        [addList addObject:model];
        
       
    } else {
       
        for (QYCLA_AddMusicModel *qyParm_listModel in array) {
            
            if ([qyParm_listModel.musicPath isEqualToString:model.musicPath]) {
                
                [addList removeObject:qyParm_listModel];
                
                break;
            }
            
        }
    }
    
    [QYCLA_UserDefaults qyFunc_storeAddedMusicList:[addList copy]];
    
    [QYCLA_UserDefaults qyFunc_storeMusicList:self.dataSourceArray];
    
    
    
    if (self.qyParm_updateHandler) {
        self.qyParm_updateHandler(model);
    }
    
}


- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];

    return (!model.cannotDelete);
  
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    
    kWeakObj(self);
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
     
        model.isAdd = NO;
        [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:model.musicPath];
        
        [self.dataSourceArray removeObject:model];
        
        [self.tableView reloadData];
        
        
        [QYCLA_UserDefaults qyFunc_storeMusicList:self.dataSourceArray];
        
        [self deleteAddList:model.musicPath];
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler(model);
        }

    }];
    action1.backgroundColor = kColor(0xFF2424);
    
    return @[action1];
    
}

- (void)deleteAddList:(NSString *)musicPath {
    NSArray *array = [QYCLA_UserDefaults qyFunc_getAddedMusicList];
          
          NSMutableArray <QYCLA_AddMusicModel *>*addList = [array mutableCopy];
    
          
          for (QYCLA_AddMusicModel *qyParm_listModel in array) {
              
              if ([qyParm_listModel.musicPath isEqualToString:musicPath]) {
                  
                  [addList removeObject:qyParm_listModel];
                  
                  [QYCLA_UserDefaults qyFunc_storeAddedMusicList:addList];
                  
                  break;
              }
              
          }

}

- (void)qyFunc_itunes {
    QYCLA_AddMusicDirectionController *direction = [[QYCLA_AddMusicDirectionController alloc] init];
    direction.gk_navTitle = @"iTunes传输";
    [self.navigationController pushViewController:direction animated:YES];
    
}

- (void)qyFunc_local {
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

- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        
        if (self.needUpdate == YES) {
            
        }
    }
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    CGFloat itunesButtonX = 0;
    CGFloat itunesButtonY = 0;
    CGFloat itunesButtonW = self.view.width/2;
    CGFloat itunesButtonH = kScaleWidth(31);
    self.qyParm_itunesButton.frame = CGRectMake(itunesButtonX, itunesButtonY, itunesButtonW, itunesButtonH);
    
    self.qyParm_localButton.frame = CGRectMake(itunesButtonW, itunesButtonY, itunesButtonW, itunesButtonH);

    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = self.qyParm_itunesButton.bottom;
    CGFloat tableViewW = self.view.width - itunesButtonX * 2;
    CGFloat tableViewH = self.view.height - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
  
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
