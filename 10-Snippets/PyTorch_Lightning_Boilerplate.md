tags: [snippet, python, pytorch, ml]
created: 2026-05-15
# 📝 Snippet: PyTorch Lightning Boilerplate

> A production-ready boilerplate for PyTorch Lightning, including WandB logging, learning rate scheduling, and ModelCheckpointing.

```python
import pytorch_lightning as pl
import torch
import torch.nn as nn
from torch.optim.lr_scheduler import ReduceLROnPlateau
from pytorch_lightning.callbacks import ModelCheckpoint, EarlyStopping
from pytorch_lightning.loggers import WandbLogger

class LitModel(pl.LightningModule):
    def __init__(self, learning_rate=1e-3):
        super().__init__()
        self.save_hyperparameters()
        self.lr = learning_rate
        
        self.model = nn.Sequential(
            nn.Linear(768, 256),
            nn.GELU(),
            nn.Dropout(0.1),
            nn.Linear(256, 1)
        )
        self.loss_fn = nn.BCEWithLogitsLoss()

    def forward(self, x):
        return self.model(x)

    def training_step(self, batch, batch_idx):
        x, y = batch
        logits = self(x).squeeze(1)
        loss = self.loss_fn(logits, y.float())
        
        self.log("train_loss", loss, on_step=True, on_epoch=True, prog_bar=True)
        return loss

    def validation_step(self, batch, batch_idx):
        x, y = batch
        logits = self(x).squeeze(1)
        loss = self.loss_fn(logits, y.float())
        
        preds = (torch.sigmoid(logits) > 0.5).long()
        acc = (preds == y).float().mean()
        
        self.log("val_loss", loss, prog_bar=True, sync_dist=True)
        self.log("val_acc", acc, prog_bar=True, sync_dist=True)
        return loss

    def configure_optimizers(self):
        optimizer = torch.optim.AdamW(self.parameters(), lr=self.lr, weight_decay=1e-2)
        
        scheduler = ReduceLROnPlateau(
            optimizer, mode='min', factor=0.5, patience=3, verbose=True
        )
        return {
            "optimizer": optimizer,
            "lr_scheduler": {
                "scheduler": scheduler,
                "monitor": "val_loss",
                "frequency": 1
            }
        }

if __name__ == "__main__":
    model = LitModel(learning_rate=3e-4)
    
    checkpoint_callback = ModelCheckpoint(
        dirpath="checkpoints",
        filename="best-model-{epoch:02d}-{val_loss:.2f}",
        save_top_k=3,
        monitor="val_loss",
        mode="min"
    )
    early_stop_callback = EarlyStopping(
        monitor="val_loss", patience=5, mode="min"
    )
    
    wandb_logger = WandbLogger(project="vault-nlp-project")
    
    trainer = pl.Trainer(
        max_epochs=50,
        accelerator="auto",
        devices=1,
        precision="16-mixed",
        callbacks=[checkpoint_callback, early_stop_callback],
        logger=wandb_logger
    )
    

```

