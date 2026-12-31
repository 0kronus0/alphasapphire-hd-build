// Hides the menu button at the top of the Stars Deluxe iPhone app's game screen (public build beta.26) a few seconds
// after it was last wanted, with or without a controller. A swipe down from the top edge, or a finger held there, brings
// it back. Loaded into a sideloaded copy of the app; nothing else in the app changes.
//
// Works on what the app has: class GameViewController, its button in the variable _menu, action showMenu. If either is
// missing (another version of the app) this does nothing and the button stays.

#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static const CGFloat Strip = 56;            // how far down from the top edge a touch may begin
static const NSTimeInterval Shown = 3;      // seconds the button stays
static const void *Key = &Key;

@interface StarsTopEdge : NSObject <UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIViewController *game;
@property (nonatomic, weak) UIView *button;
@end

@implementation StarsTopEdge

- (void)attachTo:(UIViewController *)game button:(UIView *)button {
    self.game = game;
    self.button = button;
    UISwipeGestureRecognizer *swipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(edge:)];
    swipe.direction = UISwipeGestureRecognizerDirectionDown;
    UILongPressGestureRecognizer *hold = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(edge:)];
    hold.minimumPressDuration = 0.5;
    for (UIGestureRecognizer *g in @[ swipe, hold ]) {
        g.cancelsTouchesInView = NO;        // the game still gets every touch
        g.delaysTouchesEnded = NO;
        g.delegate = self;
        [game.view addGestureRecognizer:g];
    }
    NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
    for (NSString *name in @[ @"GCControllerDidConnectNotification", @"GCControllerDidDisconnectNotification", UIApplicationDidBecomeActiveNotification ])
        [center addObserver:self selector:@selector(show) name:name object:nil];
    [self show];
}

- (void)dealloc { [NSNotificationCenter.defaultCenter removeObserver:self]; }

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldReceiveTouch:(UITouch *)touch {
    UIView *view = self.game.view;
    return view != nil && [touch locationInView:view].y < view.safeAreaInsets.top + Strip;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }

- (void)edge:(UIGestureRecognizer *)g {
    if ([g isKindOfClass:UILongPressGestureRecognizer.class] && g.state != UIGestureRecognizerStateBegan) return;
    [self show];
}

- (void)show {
    if (!NSThread.isMainThread) { dispatch_async(dispatch_get_main_queue(), ^{ [self show]; }); return; }
    [self fadeTo:1];
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hide) object:nil];
    [self performSelector:@selector(hide) withObject:nil afterDelay:Shown];
}

- (void)hide {
    // Not under the app's own menu: it stands on the button there.
    if (self.game.presentedViewController != nil) { [self performSelector:@selector(hide) withObject:nil afterDelay:Shown]; return; }
    [self fadeTo:0];
}

- (void)fadeTo:(CGFloat)alpha {
    UIView *button = self.button;
    [UIView animateWithDuration:0.25 animations:^{ button.alpha = alpha; }];
    button.userInteractionEnabled = alpha > 0;
}
@end

static void (*s_didAppear)(id, SEL, BOOL);
static void DidAppear(UIViewController *self, SEL cmd, BOOL animated) {
    s_didAppear(self, cmd, animated);
    if (objc_getAssociatedObject(self, Key) != nil) return;
    Ivar ivar = class_getInstanceVariable(object_getClass(self), "_menu");
    id button = ivar != NULL ? object_getIvar(self, ivar) : nil;
    if (![button isKindOfClass:UIButton.class]) return;
    StarsTopEdge *edge = [StarsTopEdge new];
    objc_setAssociatedObject(self, Key, edge, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [edge attachTo:self button:button];
}

__attribute__((constructor)) static void Load(void) {
    Class game = objc_getClass("GameViewController");
    Method method = game != Nil ? class_getInstanceMethod(game, @selector(viewDidAppear:)) : NULL;
    if (method == NULL) return;
    s_didAppear = (void (*)(id, SEL, BOOL))method_getImplementation(method);
    // The class's own method, not one it shares with every other screen.
    if (!class_addMethod(game, @selector(viewDidAppear:), (IMP)DidAppear, method_getTypeEncoding(method)))
        method_setImplementation(class_getInstanceMethod(game, @selector(viewDidAppear:)), (IMP)DidAppear);
}
