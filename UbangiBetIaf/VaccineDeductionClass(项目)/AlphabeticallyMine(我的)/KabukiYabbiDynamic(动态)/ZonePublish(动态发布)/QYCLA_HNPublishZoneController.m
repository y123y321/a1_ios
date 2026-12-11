#define IMAGE_CELL_WIDTH_HEIGHT kScaleWidth(100)
#define IMAGE_CELL_LINE_SPACE kScaleWidth(14)

#define COLUMN_NUMBER 3

#import "QYCLA_HNPublishZoneController.h"
#import "QYCLA_HNPublishFuntionView.h"
#import "QYCLA_HNPublishTipsView.h"
#import "QYCLA_HNPublishImageCell.h"
#import "QYCLA_HNPlaceholderTextView.h"
#import "QYCLA_Loading.h"
#import "QYCLA_CZHUploadFileTool.h"
#import <MobileCoreServices/MobileCoreServices.h>
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZTagBottomView.h"
#import "QYCLA_XZTagsListView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_ZoneSelecMoodView.h"

@interface QYCLA_HNPublishZoneController ()<UICollectionViewDataSource, UICollectionViewDelegate, HNPlaceholderTextViewDelegate, HNPublishFuntionViewDelegate>

@property (nonatomic, weak) QYCLA_HNPublishFuntionView *qyParm_functionView;
@property (nonatomic, weak) QYCLA_HNPlaceholderTextView *qyParm_contentTV;
@property (nonatomic, weak) QYCLA_HNPublishTipsView *qyParm_tipsView;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UIButton *qyParm_sureButton;
@property (nonatomic, copy) NSString *qyParm_post_type;
@property (nonatomic, strong) NSMutableArray *qyParm_photoArray;
@property (nonatomic, strong) NSMutableArray *qyParm_videoArray;


@property (nonatomic, strong) QYCLA_XZTagBottomView *bottomView;

@property(nonatomic, strong) UIView *qyParm_bgView;

@property(nonatomic, strong) QYCLA_ZoneSelecMoodView *moodView;
@property(nonatomic, copy) NSString *mood_id;

@end

static NSString *const reuseId = @"QYCLA_HNPublishImageCell";
@implementation QYCLA_HNPublishZoneController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kLineColor;
    self.gk_navBackgroundColor = kLineColor;
    
    
    [self ttz_createNavigationBar];
    
    [self setupView];
}

- (void)setupView {
    

    
    UIView *qyParm_bgView = [[UIView alloc]initWithFrame:CGRectZero];
    qyParm_bgView.backgroundColor = kWhiteColor;
    kCornerViewBorderRadius(qyParm_bgView, kScaleWidth(12), 0, [UIColor clearColor]);
    self.qyParm_bgView = qyParm_bgView;
    [self.view addSubview:qyParm_bgView];

    [qyParm_bgView addSubview:self.bottomView];
    self.bottomView.whc_Height(kScaleWidth(24)).whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kMargin16);

    UIButton *but1 = [UIButton newBtnByPram:kTitleColor666 font:kGlobelRegularFont(11) title:@" 添加话题"];
    [but1 setImage:kIMAGEMake(kHMD("icon_topic")) forState:UIControlStateNormal];

    [qyParm_bgView addSubview:but1];
    but1.backgroundColor = kColor(0xFAFAFA);
    but1.layer.cornerRadius = kScaleWidth(12);
    but1.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16).whc_Size(kScaleWidth(74), kScaleWidth(24));
    [but1 addTarget:self action:@selector(pushListView) forControlEvents:UIControlEventTouchUpInside];
    but1.tag = 12553;
    
    QYCLA_HNPlaceholderTextView *qyParm_contentTV = [[QYCLA_HNPlaceholderTextView alloc] init];
    qyParm_contentTV.showsVerticalScrollIndicator = false;
    qyParm_contentTV.textContainerInset = UIEdgeInsetsMake(kScaleWidth(16), kScaleWidth(16), kScaleWidth(16), kScaleWidth(16));
    qyParm_contentTV.backgroundColor = kColor(0xffffff);
    qyParm_contentTV.placeholder = @"认真写下此刻想法，能获得更多评论和点赞噢~";
    qyParm_contentTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_contentTV.maxNumberOfWords = 500;
    qyParm_contentTV.qyParm_hideTips = YES;
    qyParm_contentTV.placeholderDelegate = self;
    qyParm_contentTV.font = kGlobelRegularFont(14);
    qyParm_contentTV.textColor = kTitleColor222;

    qyParm_contentTV.returnKeyType = UIReturnKeyDone;
    [self.qyParm_bgView addSubview:qyParm_contentTV];
    self.qyParm_contentTV = qyParm_contentTV;
    


    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(IMAGE_CELL_WIDTH_HEIGHT, IMAGE_CELL_WIDTH_HEIGHT);
    layout.minimumLineSpacing = IMAGE_CELL_LINE_SPACE;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[QYCLA_HNPublishImageCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.contentInset = UIEdgeInsetsMake(4, kScaleWidth(8), 4, kScaleWidth(8));
    [self.qyParm_bgView addSubview:collectionView];
    self.collectionView = collectionView;

    collectionView.whc_Height(0).whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(8, self.qyParm_contentTV);
    
    qyParm_contentTV.whc_LeftSpace(0).whc_TopSpace(kScaleWidth(40)).whc_RightSpace(0).whc_Height(kScaleWidth(255));
    qyParm_bgView.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(8)+kNavigationBarHeight).whc_RightSpace(kMargin16).whc_BottomSpaceEqualViewOffset(collectionView, -kScaleWidth(8));
    

    
    

    QYCLA_HNPublishFuntionView *qyParm_functionView = [[QYCLA_HNPublishFuntionView alloc] init];
    qyParm_functionView.delegate = self;
    [self.view addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    qyParm_functionView.whc_TopSpaceToView(0, qyParm_bgView).whc_Height(FUNCTIONVIEW_HEIGHT).whc_LeftSpace(kScaleWidth(24)).whc_RightSpace(0);
    

    QYCLA_HNPublishTipsView *qyParm_tipsView = [[QYCLA_HNPublishTipsView alloc] init];
    [self.view addSubview:qyParm_tipsView];
    self.qyParm_tipsView = qyParm_tipsView;
    
    qyParm_tipsView.whc_LeftSpace(kScaleWidth(24)).whc_TopSpaceToView(0, qyParm_functionView).whc_RightSpace(kScaleWidth(24)).whc_Height(kScaleWidth(60));


    self.mood_id = @"";


    self.qyParm_contentTV.textStorage.yy_font = kGlobelRegularFont(14);
    self.qyParm_contentTV.textStorage.yy_color = kTitleColor222;

}



- (void)showMoodView {
    if (self.moodView.dataArray) {
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:self.moodView];
        [self.moodView reloadData];
        return;;
    }
    MJWeakSelf
    [QYCLA_TagViewModel qyFunc_PostsMoodConfigWithSuccessHandler:^(id  _Nonnull responseObject) {
        NSArray *arr1 = [NSArray yy_modelArrayWithClass:[WPostsMoodModel class] json:[[responseObject objectForKey:@"list"] yy_modelToJSONString]];

        if (arr1.count > 0) {
            [weakSelf.moodView setDataArray:arr1];
            [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:weakSelf.moodView];
            [weakSelf.moodView reloadData];
        }
    }];
}

- (void)selectMood:(NSInteger)index {
    if (self.qyParm_contentTV.textStorage.length > 0 && self.mood_id.isNotBlank) {
        [self.qyParm_contentTV.textStorage deleteCharactersInRange:NSMakeRange(0, 1)];
    }
    if (index == -1) {
        self.mood_id = @"";

        [self didchange];
        return;
    }
    
    WPostsMoodModel *model = self.moodView.dataArray[index];
    self.mood_id = model.mood_id;
    
    SDAnimatedImageView *sadimg = [SDAnimatedImageView new];
    MJWeakSelf
    [sadimg qyFunc_setImageWithUrl:model.mood_icon completion:^(UIImage * _Nonnull image) {
        
        NSLog(@"%@",image);
        NSTextAttachment *attachment = [[NSTextAttachment alloc] init];
        attachment.image = image;
        attachment.bounds = CGRectMake(0, -kScaleWidth(6), kScaleWidth(26),kScaleWidth(26));
        NSMutableAttributedString *attachmentString = (NSMutableAttributedString *)[NSAttributedString attributedStringWithAttachment:attachment];
        attachmentString.yy_font = kGlobelRegularFont(14);
        attachmentString.yy_color = kTitleColor222;

        [weakSelf.qyParm_contentTV.textStorage insertAttributedString:attachmentString atIndex:0];
        
        [weakSelf didchange];
    }];
}



- (void)pushListView {
    [self.qyParm_contentTV resignFirstResponder];
    QYCLA_XZTagsListView *qyParm_listView = [[QYCLA_XZTagsListView alloc] init];
    if (self.qyParm_tags.isNotBlank) {
        qyParm_listView.selectedArr = [NSMutableArray arrayWithArray:[self.qyParm_tags componentsSeparatedByString:@","]];
    }
    qyParm_listView.addAction = ^(NSString * _Nonnull strings) {
        [self xz_addTags:strings];
    };
    [qyParm_listView presentInView:nil];
}

- (void)xz_addTags:(NSString *)qyParm_tags {
    self.qyParm_tags = qyParm_tags;
    qyParm_tags = [qyParm_tags stringByReplacingOccurrencesOfString:@"#" withString:@""];

    self.bottomView.titles = [qyParm_tags componentsSeparatedByString:@","];


    [self.qyParm_bgView viewWithTag:12553].hidden = self.bottomView.titles.count > 0;
}




- (void)ttz_createNavigationBar {
    
    
    UIButton *qyParm_sureButton = [[UIButton alloc] init];
    [qyParm_sureButton setTitle:@"发布" forState:UIControlStateNormal];
    qyParm_sureButton.titleLabel.font = kGlobelMediumFont(11);
    qyParm_sureButton.size = CGSizeMake(kScaleWidth(50), kScaleWidth(24));
    [qyParm_sureButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_sureButton setTitleColor:[kColor(0xffffff) colorWithAlphaComponent:0.5] forState:UIControlStateDisabled];
    qyParm_sureButton.backgroundColor = [kThemeColor colorWithAlphaComponent:0.5];
    qyParm_sureButton.layer.cornerRadius = kScaleWidth(14);
    qyParm_sureButton.layer.masksToBounds = YES;
    [qyParm_sureButton addTarget:self action:@selector(sureToPublish) forControlEvents:UIControlEventTouchUpInside];


    UIBarButtonItem *qyParm_sure = [[UIBarButtonItem alloc] initWithCustomView:qyParm_sureButton];
    self.gk_navRightBarButtonItem = qyParm_sure;
    self.qyParm_sureButton = qyParm_sureButton;
    
    self.qyParm_sureButton.enabled = NO;
}



- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didClickButtonWithType:(HNPublishFuntionType)buttonType {
    if (buttonType == HNPublishFuntionEmoji) {
        [self.qyParm_contentTV resignFirstResponder];
    } else if(buttonType == HNPublishFuntionMood){
        [self showMoodView];
    } else{
        BOOL qyParm_isVideo = NO;
        if (self.selectedAssets.count > 0) {
            PHAsset *asset = self.selectedAssets.firstObject;
            qyParm_isVideo = asset.mediaType == PHAssetMediaTypeVideo;
        }
        if (buttonType == HNPublishFuntionPhoto) {
            if (qyParm_isVideo == YES) {
                [Toast showTipsViewWithString:@"选择视频不能选择图片"];
                return;
            }
            self.maxImagesCount = 9;
            self.allowPickingGif = YES;
            self.allowPickingImage = YES;
            self.allowPickingVideo = NO;
        } else if (buttonType == HNPublishFuntionVideo) {
            if (qyParm_isVideo == YES) {
                [Toast showTipsViewWithString:@"只能选择一个视频"];
                return;
            } else {
                if (self.selectedAssets.count > 0) {
                    [Toast showTipsViewWithString:@"选择图片不能选择视频"];
                    return;
                }
            }
            self.maxImagesCount = 1;
            self.allowPickingVideo = YES;
            self.allowPickingImage = NO;
            self.allowPickingGif = NO;
        }
        kWeakObj(self);
        [self qyFunc_showAndBrowseImagePickerControllerWithSelectImagesSuccessHandler:^{
            kStrongObj(self);
            [self ttz_updateLayout];
            [self.collectionView reloadData];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }
}



- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didChangeHeight:(CGFloat)height {
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        CGRect inputFrame = ws.qyParm_functionView.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y = self.view.height - height;
        ws.qyParm_functionView.frame = inputFrame;
    } completion:nil];
}

- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didSelectFace:(NSString *)qyParm_face {
    [_qyParm_contentTV setText:[_qyParm_contentTV.text stringByAppendingString:qyParm_face]];
    [self qyFunc_textViewDidChange:_qyParm_contentTV];
}


- (void)ttz_updateLayout {
    if (self.selectedPhotos.count > 0) {
        NSInteger line = (self.selectedPhotos.count - 1) / COLUMN_NUMBER + 1;
        CGFloat height = line * (IMAGE_CELL_WIDTH_HEIGHT + IMAGE_CELL_LINE_SPACE) - IMAGE_CELL_LINE_SPACE + 8;
        
        self.collectionView.whc_Height(height);
        if (line > 2) {
            self.qyParm_contentTV.whc_Height(kScaleWidth(115));
        }else{
            self.qyParm_contentTV.whc_Height(kScaleWidth(160));
        }
    } else {
        
        
        self.qyParm_contentTV.whc_Height(kScaleWidth(255));
        self.collectionView.whc_Height(0);
    }
}


- (void)sureToPublish {
    
    [self.view endEditing:YES];
    NSInteger assetCount = self.selectedAssets.count;
    
    if (assetCount > 0) {
        if (assetCount == 1) {
            PHAsset *asset = self.selectedAssets.firstObject;
            BOOL qyParm_isVideo = NO;
            qyParm_isVideo = asset.mediaType == PHAssetMediaTypeVideo;
            if (qyParm_isVideo == YES) {
                self.qyParm_post_type = @"video";
                [self ttz_uploadVideo];
            } else {
                self.qyParm_post_type = kHMD("image");
                [self ttz_uploadImage];
            }
        } else {
            self.qyParm_post_type = kHMD("image");
            [self ttz_uploadImage];
        }
    } else {
        self.qyParm_post_type = kHMD("word");
        [self ttz_requestToPublishTimeLine];
    }
}

- (void)ttz_uploadVideo {
    
    PHAsset *asset = self.selectedAssets.firstObject;
    UIImage *cover = self.selectedPhotos.firstObject;
    
    dispatch_group_t group = dispatch_group_create();
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    NSString *fileName = [asset valueForKey:kHMD("filename")];


    NSString *qyParm_localPath = self.selectVideoPath.firstObject;
    dispatch_group_enter(group);
    
    dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
        
        [QYCLA_CZHFileTool qyFunc_writeVideoToFileVideoFileName:fileName qyParm_localPath:qyParm_localPath successBlock:^(NSString * _Nonnull newFilePath) {
            
            [self ttz_uploadFileWithFilePath:newFilePath type:CZHUploadFileVideo group:group];
            
        } qyFiaHandler:^{
            dispatch_group_leave(group);
        }];
        
    });
    
    dispatch_group_enter(group);
    
    dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
        
        
        
        NSString *coverFileName = [[[fileName lastPathComponent] lowercaseString] stringByReplacingOccurrencesOfString:kHMD("mp4") withString:kHMD("png")];

        
        [self ttz_writeImageToLocalWithImage:cover fileName:coverFileName group:group];
    });
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        
        
        [self ttz_requestToPublishTimeLine];
        
    });
}

- (void)ttz_uploadImage {
    
    NSInteger assetCount = self.selectedAssets.count;
    
    dispatch_group_t group = dispatch_group_create();
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    for (NSInteger i = 0; i < assetCount; i++) {
        
        
        dispatch_group_enter(group);
        
        dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
            
            UIImage *qyParm_selectImage = self.selectedPhotos[i];
            
            PHAsset *selectAsset = self.selectedAssets[i];
            
            NSString *fileName = [selectAsset valueForKey:kHMD("filename")];


            
            BOOL qyParm_isGif = [fileName containsString:kHMD("GIF")];

            
            if (qyParm_isGif) {
                [self ttz_isGifWithPhAsset:selectAsset animatedImage:qyParm_selectImage group:group];
            } else {
                [self ttz_writeImageToLocalWithImage:qyParm_selectImage fileName:fileName group:group];
            }
            
            
        });
    }
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        
        [self ttz_requestToPublishTimeLine];
        
    });
    
}

- (void)ttz_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage group:(dispatch_group_t)group{
    
    if (@available(iOS 9.0, *)) {
        NSArray *resourceList = [PHAssetResource assetResourcesForAsset:asset];
        [resourceList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            PHAssetResource *resource = obj;
            PHAssetResourceRequestOptions *option = [[PHAssetResourceRequestOptions alloc]init];
            option.networkAccessAllowed = YES;
            if ([resource.uniformTypeIdentifier isEqualToString:kHMD("com.compuserve.gif")]) {

                NSString *fileName = [QYCLA_CZHFileTool qyFunc_appendTimeStampWithFileName:resource.originalFilename];
                NSString *imageFilePath = [QYCLA_CZHFileTool qyFunc_getGIFPhotoFilePathWithFileName:fileName];
                
                
                __block NSData *data = [[NSData alloc]init];
                [[PHAssetResourceManager defaultManager] writeDataForAssetResource:resource toFile:[NSURL fileURLWithPath:imageFilePath]  options:option completionHandler:^(NSError * _Nullable error) {
                    if (error) {
                        kLog(@"error:%@",error);
                        if(error.code == -1){
                            data = [NSData dataWithContentsOfURL:[NSURL fileURLWithPath:imageFilePath]];
                        }
                        
                        [self ttz_uploadFileWithFilePath:imageFilePath type:CZHUploadFilePhoto group:group];
                        
                    } else {
                        data = [NSData dataWithContentsOfURL:[NSURL fileURLWithPath:imageFilePath]];
                        [self ttz_uploadFileWithFilePath:imageFilePath type:CZHUploadFilePhoto group:group];
                        
                    }
                }];
                
            }else{
                
            }
        }];
    } else {
        
        PHCachingImageManager *imageManager = [[PHCachingImageManager alloc] init];
        
        PHImageRequestOptions *options = [[PHImageRequestOptions alloc] init];
        options.resizeMode = PHImageRequestOptionsResizeModeFast;
        options.networkAccessAllowed = YES;
        
        [imageManager requestImageDataForAsset:asset options:options resultHandler:^(NSData * _Nullable imageData, NSString * _Nullable dataUTI, UIImageOrientation orientation, NSDictionary * _Nullable info) {
            
            NSString *fileName = [[asset valueForKey:kHMD("filename")] lowercaseString];


            
            NSString *imageFilePath = [QYCLA_CZHFileTool qyFunc_getGIFPhotoFilePathWithFileName:fileName];
            
            BOOL success = [imageData writeToFile:imageFilePath atomically:YES];
            
            if (success) {
                
                if ([dataUTI isEqualToString:(__bridge NSString *)kUTTypeGIF]) {
                    
                    [self ttz_uploadFileWithFilePath:imageFilePath type:CZHUploadFilePhoto group:group];
                } else {
                    [self ttz_writeImageToLocalWithImage:animatedImage fileName:fileName group:group];
                }
            }
        }];
        
    }
}


- (void)ttz_writeImageToLocalWithImage:(UIImage *)image fileName:(NSString *)fileName group:(dispatch_group_t)group {
    
    [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:image imageFileName:fileName successBlock:^(NSString * _Nonnull newFilePath) {
        
        [self ttz_uploadFileWithFilePath:newFilePath type:CZHUploadFilePhoto group:group];
    } qyFiaHandler:^{
        dispatch_group_leave(group);
    }];
}


- (void)ttz_uploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type group:(dispatch_group_t)group {
    
    [self.qyParm_photoArray removeAllObjects];
    [self.qyParm_videoArray removeAllObjects];
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        kLog(@"----imagepicker上传成功--%@", qyParm_urlString);
        dispatch_group_leave(group);
        if (type == CZHUploadFilePhoto) {
            [self.qyParm_photoArray addObject:qyParm_urlString];
        } else if (type == CZHUploadFileVideo) {
            [self.qyParm_videoArray addObject:qyParm_urlString];
        }
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        kLog(@"----imagepicker上传失败--%@", error);
        dispatch_group_leave(group);
    } progressHandler:^(CGFloat progress) {
        kLog(@"----imagepicker上传进度--%f", progress);
    } showLoading:false];
}


- (void)ttz_requestToPublishTimeLine {
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];

    
    NSString *images = [self.qyParm_photoArray componentsJoinedByString:@","];
    NSString *location = @"未知";
    NSString *text = self.qyParm_contentTV.text;
    if (self.qyParm_contentTV.textStorage.length > 0 && self.mood_id.isNotBlank) {
        NSMutableAttributedString *att = [[NSMutableAttributedString alloc]initWithAttributedString:self.qyParm_contentTV.textStorage];
        [att deleteCharactersInRange:NSMakeRange(0, 1)];
        text = att.string;
    }

    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("post_content")] = text;
    parametes[kHMD("post_type")] = self.qyParm_post_type;
    parametes[kHMD("images")] = images;
    parametes[@"video"] = self.qyParm_videoArray.firstObject;
    parametes[kHMD("position")] = location;
    parametes[kHMD("tags")] = [self.qyParm_tags stringByReplacingOccurrencesOfString:@"#" withString:@""];
    parametes[kHMD("mood_id")] = self.mood_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/add") pamameters:parametes qySucHandler:^(id  _Nonnull responseObject) {
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];

        
        [Toast showTipsViewWithString:@"发布动态成功"];
  
        if (self.qyParm_publishSuccessHandler) {
            self.qyParm_publishSuccessHandler();
        }
        [self cancelToPublish];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    } qyParm_endRefresh:^{
            
    } showLoading:false];
}



- (void)cancelToPublish {
    [self.navigationController popViewControllerAnimated:YES];
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    kLog(@"刷新---%ld", self.selectedPhotos.count);
    return self.selectedPhotos.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    kLog(@"重新刷新---%ld", self.selectedPhotos.count);
    QYCLA_HNPublishImageCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    [cell qyFunc_setCellDataWithAsset:self.selectedAssets[indexPath.item] image:self.selectedPhotos[indexPath.item] indexPath:indexPath];
    kWeakObj(self);
    cell.qyParm_deleteHandler = ^(QYCLA_HNPublishImageCell * _Nonnull cell, PHAsset * _Nonnull asset, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self ttz_deleteImageWithIndexPath:indexPath];
    };
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    kWeakObj(self);
    [self qyFunc_previewPhotoOrVideoWithIndexPath:indexPath didFinishPickingPhotosHandler:^(NSArray<UIImage *> * _Nonnull qyParm_photos, NSArray * _Nonnull assets, BOOL isSelectOriginalPhoto) {
        kStrongObj(self);
        if (self.selectedPhotos.count % COLUMN_NUMBER == 0) {
            [self ttz_updateLayout];
        }
        if (self.selectedPhotos.count > 0) {
            [self.collectionView reloadData];
        }
    }];
}

- (void)ttz_deleteImageWithIndexPath:(NSIndexPath *)indexPath {
    if (self.selectedPhotos.count <= 0) {
        return;
    }
    [self.selectedPhotos removeObjectAtIndex:indexPath.item];
    [self.selectedAssets removeObjectAtIndex:indexPath.item];
    
    if (self.selectedPhotos.count % COLUMN_NUMBER == 0) {
        [self ttz_updateLayout];
    }
    if (self.selectedPhotos.count > 0) {
        [self.collectionView reloadData];
    }
    kLog(@"删除---%ld", self.selectedPhotos.count);
}

- (void)qyFunc_textViewDidChange:(QYCLA_HNPlaceholderTextView *)textView {
    kLog(@"textView---%@", textView.text);
    [self didchange];
}

- (void)didchange {
    if (self.qyParm_contentTV.text.length > 0) {
        self.qyParm_sureButton.backgroundColor= kThemeColor;
        self.qyParm_sureButton.enabled = YES;
    } else {
        self.qyParm_sureButton.backgroundColor= [kThemeColor colorWithAlphaComponent:0.5];
        self.qyParm_sureButton.enabled = NO;
        
        self.mood_id = @"";

        [self.moodView clearSelect];
    }
}


- (QYCLA_XZTagBottomView *)bottomView {
    if (!_bottomView) {
        MJWeakSelf;
        _bottomView = [[QYCLA_XZTagBottomView alloc] init];
        _bottomView.qyParm_isEdit = true;
        if (weakSelf.qyParm_tags.isNotBlank) {
            _bottomView.titles = [self.qyParm_tags componentsSeparatedByString:@","];

        }
        _bottomView.qyParm_cilkArr = ^(NSArray * _Nonnull qyParm_models) {
            weakSelf.qyParm_tags = [qyParm_models componentsJoinedByString:@","];

            
            [weakSelf.qyParm_bgView viewWithTag:12553].hidden = qyParm_models.count > 0;
        };
    }
    return _bottomView;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    kLog(@"---%@销毁了", self);
}


- (NSMutableArray *)qyParm_photoArray {
    if (!_qyParm_photoArray) {
        _qyParm_photoArray = [NSMutableArray array];
    }
    return _qyParm_photoArray;
}

- (NSMutableArray *)qyParm_videoArray {
    if (!_qyParm_videoArray) {
        _qyParm_videoArray = [NSMutableArray array];
    }
    return _qyParm_videoArray;
}


- (QYCLA_ZoneSelecMoodView *)moodView{
    if (!_moodView) {
        QYCLA_ZoneSelecMoodView *vciew = [QYCLA_ZoneSelecMoodView new];
        MJWeakSelf
        [vciew setClickBlock:^(NSInteger index) {
            [weakSelf selectMood:index];
        }];
        _moodView = vciew;
    }
    return _moodView;
}


@end

 











