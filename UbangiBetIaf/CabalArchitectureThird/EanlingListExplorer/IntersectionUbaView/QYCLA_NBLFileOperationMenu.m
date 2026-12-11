
#import "QYCLA_NBLFileOperationMenu.h"
#import "QYCLA_NBLFileOperationInfo.h"
#import "QYCLA_NBLFileOperationItemCell.h"

@interface QYCLA_NBLFileOperationMenu()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSArray *options;

@end

static NSString *cellReuseIdentifier = @"cellReuseIdentifier";

@implementation QYCLA_NBLFileOperationMenu


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.borderWidth = 1 / [UIScreen mainScreen].scale;
        self.layer.cornerRadius = 4;
        self.clipsToBounds = YES;
        self.layer.borderColor = [UIColor lightGrayColor].CGColor;
        [self addSubview:self.tableView];
    }

    return self;
}


- (UITableView *)tableView
{
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:self.bounds];
        tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        tableView.scrollEnabled = NO;
        tableView.delegate = self;
        tableView.dataSource = self;
        [tableView registerClass:[QYCLA_NBLFileOperationItemCell class]
          forCellReuseIdentifier:cellReuseIdentifier];
        _tableView = tableView;
    }
    
    return _tableView;
}


- (NSArray *)options
{
    if (!_options) {
        QYCLA_NBLFileOperationInfo *showInfo = [[QYCLA_NBLFileOperationInfo alloc] init];
        showInfo.qyParm_operationType = kNBLFileOperationTypeShowGallery;
        QYCLA_NBLFileOperationInfo *editInfo = [[QYCLA_NBLFileOperationInfo alloc] init];
        editInfo.qyParm_operationType = kNBLFileOperationTypeEdit;
        QYCLA_NBLFileOperationInfo *sortInfo = [[QYCLA_NBLFileOperationInfo alloc] init];
        sortInfo.qyParm_operationType = kNBLFileOperationTypeSort;
        NSArray *options = [NSArray arrayWithObjects:showInfo, editInfo, sortInfo, nil];
        _options = options;
    }
    
    return _options;
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.options.count;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 30;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLFileOperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:cellReuseIdentifier];
    QYCLA_NBLFileOperationInfo *operationInfo = self.options[indexPath.row];
    [cell updateCellWithOperationInfo:operationInfo];
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    QYCLA_NBLFileOperationInfo *operationInfo = self.options[indexPath.row];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(choseOperationType:)]) {
        [self.delegate choseOperationType:operationInfo.qyParm_operationType];
    }
    
    if (operationInfo.qyParm_operationType == kNBLFileOperationTypeShowList) {
        operationInfo.qyParm_operationType = kNBLFileOperationTypeShowGallery;
    } else if (operationInfo.qyParm_operationType == kNBLFileOperationTypeShowGallery) {
        operationInfo.qyParm_operationType = kNBLFileOperationTypeShowList;
    }
    
    [self.tableView reloadData];
}

@end
