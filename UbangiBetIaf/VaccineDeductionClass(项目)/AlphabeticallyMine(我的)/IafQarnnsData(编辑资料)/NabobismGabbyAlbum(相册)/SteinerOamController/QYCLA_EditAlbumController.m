
#import "QYCLA_EditAlbumController.h"
#import "QYCLA_EidtAlbumBottomView.h"
#import "QYCLA_EditAlbumCell.h"
#import "QYCLA_EditAlbumModel.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_YZEUploadProcessTool.h"
@interface QYCLA_EditAlbumController ()<YZEEidtAlbumBottomViewDelegate, UICollectionViewDelegate,
UICollectionViewDataSource>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) QYCLA_EidtAlbumBottomView *bottomView;
@property (nonatomic, weak) UIButton *qyParm_editButton;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSMutableArray *qyParm_deleteArray;
@property (nonatomic, assign) NSInteger qyParm_uploadingCount;

@property (nonatomic, strong) UIView *qyParm_bgContentView;
@property (nonatomic, strong) UILabel *qyParm_tipLab;

@property (nonatomic, weak) UIButton *qyParm_backBtn;

@end
static NSString * const reuseId = @"QYCLA_EditAlbumCell";
static NSInteger const qyParm_MAX_PHOTO_COUNT = 9;

@implementation QYCLA_EditAlbumController

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)qyParm_deleteArray {
    
    if (!_qyParm_deleteArray) {
        _qyParm_deleteArray = [NSMutableArray array];
    }
    return _qyParm_deleteArray;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.qyParm_uploadingCount = 0;
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_config];
    
    [self qyFunc_setUpView];
    
    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_config {
    
    self.maxImagesCount = 1;
    self.allowPickingVideo= NO;
    self.allowPickingGif = NO;
    self.allowCrop = YES;
    self.allowTakePicture = YES;
    self.uploadByself = YES;
    
    CGFloat cropW = kWidth;
    CGFloat cropH = kWidth;
    CGFloat cropX = (self.view.width - cropW) * 0.5;
    CGFloat cropY = (self.view.height - cropH) * 0.5;
    self.cropRect = CGRectMake(cropX, cropY, cropW, cropH);
    
}

- (void)eiliao_setUpNavigationBar {
    
    
    self.gk_navTitle = @"相册";
    
   UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back:) image:[UIImage backNavBlackStr]];

    _qyParm_backBtn = backItem.customView;
    [_qyParm_backBtn setImage:[UIImage backNavBlack] forState:(UIControlStateNormal)];

    [_qyParm_backBtn setImage:kIMAGEMake(kHMD("icon_down_grey")) forState:(UIControlStateSelected)];

    
    
    
    self.gk_navLeftBarButtonItem = backItem;
    
    
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.backgroundColor = [UIColor clearColor];
    btn.titleLabel.font = kGlobelRegularFont(14);
    [btn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [btn setTitle:@"管理" forState:UIControlStateNormal];
    [btn setTitle:@"删除" forState:UIControlStateSelected];
    [btn addTarget:self action:@selector(qyFunc_edit:) forControlEvents:(UIControlEventTouchUpInside)];
    
    UIBarButtonItem *editItem = [[UIBarButtonItem alloc] initWithCustomView:btn];
    self.gk_navRightBarButtonItem = editItem;
    self.qyParm_editButton = editItem.customView;
    self.qyParm_editButton.hidden = YES;
}

- (void)back:(UIButton *)sender {
    
    if (sender.selected) {
        
        [self.qyParm_deleteArray removeAllObjects];
        
        self.qyParm_editButton.selected = !self.qyParm_editButton.selected;
        
        if (self.qyParm_editButton.selected) {
            [self.dataSourceArray removeLastObject];
        } else {
            QYCLA_EditAlbumModel *addModel = [QYCLA_EditAlbumModel new];
            addModel.isAdd = true;
            [self.dataSourceArray addObject:addModel];
        }
        
        [self.bottomView qyFunc_updateBottomWithStatus:self.qyParm_editButton.selected];
        
        for (QYCLA_EditAlbumModel *model in self.dataSourceArray) {
            model.isEdit = self.qyParm_editButton.selected;
            model.isSelect = NO;
        }
        [self.collectionView reloadData];
        
        [self.bottomView qyFunc_updateBottomDeleteStatus:self.qyParm_deleteArray.count];
        
        self.qyParm_backBtn.selected = false;
        
    } else {
        
        [self.navigationController popViewControllerAnimated:true];
    }
    
}


- (void)qyFunc_setUpView {
    
    self.view.backgroundColor = kLineColor;
    
    _qyParm_bgContentView = [[UIView alloc] init];
    _qyParm_bgContentView.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:_qyParm_bgContentView];
    
    [_qyParm_bgContentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8) + kNavigationBarHeight);
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        
    }];
    
    
    NSMutableAttributedString *qyParm_tips = [[NSMutableAttributedString alloc] initWithString:@"官方提醒：\n图片涉黄将审核不通过或将被删除，严重者将冻结账号。"];
    qyParm_tips.yy_lineSpacing = kScaleWidth(10);
    qyParm_tips.yy_color = kTitleColor999;
    qyParm_tips.yy_font = kGlobelRegularFont(12);
    
    UILabel *qyParm_tipLab = [[UILabel alloc] init];
    self.qyParm_tipLab = qyParm_tipLab;
    qyParm_tipLab.numberOfLines = 0;
    qyParm_tipLab.attributedText = qyParm_tips;
    [_qyParm_bgContentView addSubview:qyParm_tipLab];
    [qyParm_tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-kScaleWidth(24));
        make.left.offset(kScaleWidth(8));
    }];
    
    
    UICollectionViewFlowLayout *flowlayout = [[UICollectionViewFlowLayout alloc] init];
    flowlayout.itemSize = CGSizeMake(kScaleWidth(100), kScaleWidth(100));
    flowlayout.minimumInteritemSpacing = 0;
    flowlayout.minimumLineSpacing = kScaleWidth(6);
    flowlayout.sectionInset = UIEdgeInsetsMake(kScaleWidth(8), kScaleWidth(8), 0, kScaleWidth(8));
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:flowlayout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    self.qyParm_associatedScollView = collectionView;
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[QYCLA_EditAlbumCell class] forCellWithReuseIdentifier:reuseId];
    [_qyParm_bgContentView addSubview:collectionView];
    self.collectionView = collectionView;
    
    [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(_qyParm_bgContentView);
        make.height.offset(kScaleWidth(110));
        make.bottom.equalTo(qyParm_tipLab.mas_top).offset(-kScaleWidth(24));
    }];
    
    
    
    
    
}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/images") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        
        NSArray *list = [data valueForKey:@"list"];


        
        
        [self.dataSourceArray removeAllObjects];
        
        for (NSDictionary *dic in list) {
            
            QYCLA_EditAlbumModel *model = [QYCLA_EditAlbumModel qyFunc_modelWithJson:dic];
            [self.dataSourceArray addObject:model];
        }
        
        
        if (self.dataSourceArray.count < qyParm_MAX_PHOTO_COUNT) {
            QYCLA_EditAlbumModel *addModel = [QYCLA_EditAlbumModel new];
            addModel.isAdd = true;
            [self.dataSourceArray addObject:addModel];
        }
        
        [self qyParm_changeHeight];
        
        
        [self.collectionView reloadData];
        
        [self qyFunc_needShowEdit];
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNoPhoto display:self.dataSourceArray.count > 0 ? NO : YES networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_EditAlbumCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_EditAlbumModel *model = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_EditAlbumModel *model = self.dataSourceArray[indexPath.item];
    
    if (model.isAdd) {
        
        [self qyFunc_didTouchToAddPhotoWithBottomView:nil];
        
        return;
    }
    
    if (self.qyParm_editButton.selected == YES) {
        
        model.isSelect =  !model.isSelect;
        
        [collectionView reloadItemsAtIndexPaths:@[indexPath]];
        
        if (model.isSelect == YES) {
            [self.qyParm_deleteArray addObject:model];
        } else {
            [self.qyParm_deleteArray removeObject:model];
        }
        
        [self.bottomView qyFunc_updateBottomDeleteStatus:self.qyParm_deleteArray.count];
        
    } else {
        UIView *qyParm_fromView = nil;
        
        NSMutableArray *items = [NSMutableArray new];
        
        for (NSInteger i = 0; i < self.dataSourceArray.count; i++) {
            
            QYCLA_EditAlbumModel *model = self.dataSourceArray[i];
            if (model.isAdd) continue;
            
            QYCLA_EditAlbumCell * cell = (QYCLA_EditAlbumCell *)[self.collectionView cellForItemAtIndexPath:[NSIndexPath indexPathForRow:i inSection:0]];
            
            UIImageView *imageView = cell.qyParm_photoImageView;
            
            YYPhotoGroupItem *item = [YYPhotoGroupItem new];
            item.qyParm_thumbView = imageView;
            item.qyParm_largeImageURL = [NSURL URLWithString:model.user_image_url];
            item.qyParm_largeImageSize = CGSizeMake(kWidth, kHeight);
            [items addObject:item];
            if (i == indexPath.row) {
                qyParm_fromView = imageView;
            }
            
        }
        
        QYCLA_YYPhotoGroupView *v = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
        [v qyFunc_presentFromImageView:qyParm_fromView toContainer:self.navigationController.view animated:YES completion:nil];
        
    }
}


- (void)qyFunc_needShowEdit {
    
    self.qyParm_editButton.hidden = !self.dataSourceArray.count;
    
}

- (void)qyFunc_edit:(UIButton *)sendr {
    if (sendr.selected) {
        [self qyFunc_didTouchToDeletePhotoWithBottomView:nil];
        return;
    }
    
    [self.qyParm_deleteArray removeAllObjects];
    
    self.qyParm_editButton.selected = !self.qyParm_editButton.selected;
    
    if (self.qyParm_editButton.selected) {
        [self.dataSourceArray removeLastObject];
    } else {
        QYCLA_EditAlbumModel *addModel = [QYCLA_EditAlbumModel new];
        addModel.isAdd = true;
        [self.dataSourceArray addObject:addModel];
    }
    
    [self.bottomView qyFunc_updateBottomWithStatus:self.qyParm_editButton.selected];
    
    for (QYCLA_EditAlbumModel *model in self.dataSourceArray) {
        model.isEdit = self.qyParm_editButton.selected;
        model.isSelect = NO;
    }
    [self.collectionView reloadData];
    
    [self.bottomView qyFunc_updateBottomDeleteStatus:self.qyParm_deleteArray.count];
   
    self.qyParm_backBtn.selected = true;
}

- (void)qyFunc_didTouchToAddPhotoWithBottomView:(QYCLA_EidtAlbumBottomView *)bottomView {
    
    
    if ((self.dataSourceArray.count + self.qyParm_uploadingCount) > qyParm_MAX_PHOTO_COUNT) {
        
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"最大上传数量%ld张", qyParm_MAX_PHOTO_COUNT]];
        
        return;
    }
    
    kWeakObj(self);
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        
        self.qyParm_uploadingCount ++;
        
        [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:url type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            
            [self qyFunc_addPhotoWithUrl:qyParm_urlString];
            
            self.qyParm_uploadingCount --;
            
        } qyFiaHandler:^{
            
            self.qyParm_uploadingCount --;
            
        }];
    }];
    
}

- (void)qyFunc_addPhotoWithUrl:(NSString *)url {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("image_url")] = url;
    
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/addImage") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        
        
        QYCLA_EditAlbumModel *model = [QYCLA_EditAlbumModel qyFunc_modelWithJson:data];
        
        [self.dataSourceArray insertObject:model atIndex:self.dataSourceArray.count-1];
        
        if (self.dataSourceArray.count > qyParm_MAX_PHOTO_COUNT) {
            [self.dataSourceArray removeLastObject];
        }
        
        [self.collectionView reloadData];
        
        [self qyParm_changeHeight];
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
        [self qyFunc_needShowEdit];
        
        [self.bottomView qyFunc_updateBottomAddStatus:!(self.qyParm_deleteArray.count >= qyParm_MAX_PHOTO_COUNT)];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (void)qyFunc_didTouchToDeletePhotoWithBottomView:(QYCLA_EidtAlbumBottomView *)bottomView {
    
    
    NSMutableArray *temple = [NSMutableArray array];
    for (QYCLA_EditAlbumModel *model in self.qyParm_deleteArray) {
        [temple addObject:model.user_image_id];
    }
    NSString *deleteIds = [temple componentsJoinedByString:@","];

    if (!deleteIds.isNotBlank) {
        [Toast showTipsViewWithString:@"请选择您要删除的照片哦~"];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("image_ids")] = deleteIds;
    
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/deleteImage") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self.dataSourceArray removeObjectsInArray:self.qyParm_deleteArray];
        [self.qyParm_deleteArray removeAllObjects];
        
        [self back:self.qyParm_backBtn];
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
        [self qyFunc_needShowEdit];
        
        [self.bottomView qyFunc_updateBottomAddStatus:!(self.qyParm_deleteArray.count >= qyParm_MAX_PHOTO_COUNT)];
        
        if (self.dataSourceArray.count < qyParm_MAX_PHOTO_COUNT) {
            
            QYCLA_EditAlbumModel *model = self.dataSourceArray.lastObject;
            
            if (!model.isAdd) {
                QYCLA_EditAlbumModel *addModel = [QYCLA_EditAlbumModel new];
                addModel.isAdd = true;
                [self.dataSourceArray addObject:addModel];
            }
        }
        [self qyParm_changeHeight];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    [super didMoveToParentViewController:parent];
    
    if(parent == nil) {
        
        NSArray *newesArray;
        
        if (self.dataSourceArray.count >= 5) {
            
            newesArray = [self.dataSourceArray subarrayWithRange:NSMakeRange(0, 4)];
            
        } else {
            [self.dataSourceArray removeLastObject];
            newesArray = [self.dataSourceArray copy];
        }
        
        QYCLA_UserDetailModel *newDetailModel = [QYCLA_UserDefaults qyFunc_getUserDetailModel];
        newDetailModel.images = newesArray;
        [QYCLA_UserDefaults qyFunc_storeUserDetailModel:newDetailModel];
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler(newesArray);
        }
    }
    
}

- (void)qyParm_changeHeight {
    
    NSInteger row = ceil(self.dataSourceArray.count/3.0);
    NSInteger h = (row * kScaleWidth(110));
    
    [UIView animateWithDuration:0.3 animations:^{
        [self.collectionView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(h);
        }];
        [self.qyParm_bgContentView layoutIfNeeded];
    }];
    [_qyParm_bgContentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
}

@end
