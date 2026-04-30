<template>
  <el-container style="min-height: 100vh; padding: 24px; background: #f5f7fa;">
    <el-main>
      <el-card style="max-width: 520px; margin: 0 auto 20px;">
        <template #header>
          <strong>合同系统登录（演示）</strong>
        </template>
        <el-form label-width="80px">
          <el-form-item label="账号">
            <el-input v-model="loginForm.username" placeholder="admin" />
          </el-form-item>
          <el-form-item label="密码">
            <el-input v-model="loginForm.password" type="password" placeholder="******" />
          </el-form-item>
          <el-button type="primary">登录</el-button>
        </el-form>
      </el-card>

      <el-card>
        <template #header>
          <strong>合同台账（静态页）</strong>
        </template>
        <el-table :data="contracts" style="width: 100%">
          <el-table-column prop="contractNo" label="合同编号" width="140" />
          <el-table-column prop="name" label="合同名称" />
          <el-table-column prop="counterparty" label="相对方" />
          <el-table-column prop="amount" label="金额" width="120" />
          <el-table-column prop="status" label="状态" width="100" />
        </el-table>
      </el-card>
    </el-main>
  </el-container>
</template>

<script setup>
import { reactive } from 'vue'

const loginForm = reactive({ username: 'admin', password: '' })

const contracts = [
  { contractNo: 'HT-2026-0001', name: '采购框架协议', counterparty: 'A科技有限公司', amount: '¥320,000', status: '审批中' },
  { contractNo: 'HT-2026-0002', name: '年度服务合同', counterparty: 'B数据公司', amount: '¥980,000', status: '已生效' }
]
</script>
