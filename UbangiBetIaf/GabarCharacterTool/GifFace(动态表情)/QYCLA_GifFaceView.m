
#import "QYCLA_GifFaceView.h"
#import "QYCLA_GifFaceTool.h"
#import "QYCLA_GifFaceModel.h"
#import "QYCLA_GifFaceDetailView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
@interface QYCLA_GifFaceView ()<UIGestureRecognizerDelegate, YZEGifFaceDetailViewDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) QYCLA_GifFaceDetailView *detailView;
@property (nonatomic, weak) UICollectionView *colloctionView;
@property (nonatomic, strong) NSMutableArray *faceArray;
@end

@implementation QYCLA_GifFaceView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_getData];
        
      
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}


- (void)qyFunc_setUpView {
    

    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(213);
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kRGBColor(0x05001A, 0.95);
    containerView.frame = containerViewF;
    [self addSubview:containerView];
    self.containerView = containerView;
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    
    QYCLA_GifFaceDetailView *detailView = [[QYCLA_GifFaceDetailView alloc] init];
    detailView.delegate = self;
    detailView.backgroundColor = kRGBColor(0x05001A, 0.95);
    [containerView addSubview:detailView];
    self.detailView = detailView;
    
}

- (void)qyFunc_getData {
    
    [[QYCLA_GifFaceTool shareInstance] qyFunc_downloadGifFaceWithGifFaceData:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *gift = [data valueForKey:@"list"];



        
        NSMutableArray *templeArray = [NSMutableArray array];
        for (NSInteger i = 0; i < gift.count; i++) {
            
            QYCLA_GifFaceModel *faceModel = [QYCLA_GifFaceModel qyFunc_modelWithJson:gift[i]];
            
            [templeArray addObject:faceModel];
        }
        
        YZEGifFaceTotalModel *totalModel = [[YZEGifFaceTotalModel alloc] init];
        totalModel.rowCount = 2;
        totalModel.itemCountPerRow = 4;
        totalModel.needBackDelete = NO;
        totalModel.items = [templeArray copy];
        
        [self.faceArray addObject:totalModel];
        
        [self.detailView qyFunc_setViewDataWithArray:self.faceArray];
    }];
}


- (void)qyFunc_detailViewScrollToMenuIndex:(NSInteger)index {
    
}

- (void)qyFunc_detailViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    [self qyFunc_hideView];
    
    YZEGifFaceTotalModel *qyParm_total = self.faceArray[indexPath.section];
    
    QYCLA_GifFaceModel *detailModel = qyParm_total.items[indexPath.item];
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("emoticon_id")] = detailModel.seat_emoticon_id;

    parameters[@"room_id"] = self.baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/sendSeatEmoticon") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}



- (void)qyFunc_showView {
    
   
    self.hidden = NO;
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.1);
        
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        self.hidden = YES;
        
       
    }];
}


-(void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat detailViewX = 0;
    CGFloat detailViewH = ITEM_HEIGHE * 2;
    CGFloat detailViewY = kScaleWidth(11);
    CGFloat detailViewW = self.containerView.width - detailViewX * 2;
    self.detailView.frame = CGRectMake(detailViewX, detailViewY, detailViewW, detailViewH);

}




- (NSMutableArray *)faceArray {
    
    if (!_faceArray) {
        _faceArray = [NSMutableArray array];
    }
    return _faceArray;
    
}


@end
