# Linux Storage Management — Practice Lab

**Goal:** Understand Linux disks, partitions, filesystems and how to expand an existing root filesystem on an Ubuntu EC2 instance.

> This is a practice guide. Run it on a disposable lab instance, not on a production server. Take a snapshot/backup before changing partitions. Device names and partition numbers can differ.

## 1. Inspect storage

```bash
lsblk
lsblk -f
df -h
sudo fdisk -l
```

- `lsblk`: lists block devices and partitions.
- `lsblk -f`: also shows filesystem type, UUID and mount point.
- `df -h`: shows mounted filesystem usage in readable units.
- `fdisk -l`: displays partition table information.

## 2. Example EC2 root-volume expansion (Ubuntu)

Example scenario: increase the existing EBS root volume from 8 GiB to 16 GiB in the AWS console. Do **not** create a second EBS volume for this exercise.

1. Stop the EC2 instance.
2. In **EC2 → Elastic Block Store → Volumes**, select the root volume.
3. Choose **Modify volume**, set the size to 16 GiB and confirm.
4. Wait until the modification is available/optimizing as appropriate, then start the instance.
5. Connect to Ubuntu and inspect the actual device name:

```bash
lsblk
df -hT /
```

For a common Nitro-based Ubuntu EC2 layout, the disk may be `/dev/nvme0n1` and the root partition may be partition `1`. **Use the names shown by your own `lsblk`; do not blindly copy them.**

If `growpart` is installed, grow the existing partition (example only):

```bash
sudo growpart /dev/nvme0n1 1
```

Then grow the filesystem. For ext4:

```bash
sudo resize2fs /dev/nvme0n1p1
```

Some Ubuntu cloud images expose the root filesystem through `/dev/root`; confirm the real partition with `lsblk -f`. If the filesystem is XFS, use the appropriate XFS grow command for its mounted path instead of `resize2fs`.

Finally verify:

```bash
lsblk
df -hT /
```

## 3. Useful command practice

```bash
du -sh ~
df -h
sudo blkid
mount
findmnt /
```

## 4. What to record for your portfolio

- Before and after `lsblk` output.
- Before and after `df -hT /` output.
- The EBS volume size before and after modification.
- A short note explaining why a 16 GiB disk may show slightly less usable filesystem space (units and filesystem metadata/reserved space).

Do not publish AWS account IDs, public IPs, private keys, access keys or other credentials in screenshots.

## 5. Cleanup

When finished, stop or terminate the disposable instance if you no longer need it. Check the EBS volume and snapshot list separately: a volume or snapshot can remain and may incur charges depending on your AWS account and pricing. Delete only resources you have positively identified as lab resources.
