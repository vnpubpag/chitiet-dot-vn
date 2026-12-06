<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_pluc_01_1_BK_XSBHĐC">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c" colspan="3">
					<xsl:variable name="date" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/>

						<b>[01]</b> Kỳ tính thuế: Năm <xsl:value-of select="substring-after(substring-after($date, '/'), '/')"/>
					
					</td>
				</tr>
				
				
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> Mã số thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_giamthue_NQ43">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
		<!-- <tr>
	                <td><i><b><u>Ghi chú:</u></b>Doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp kê khai toàn bộ cá nhân có phát sinh doanh thu trong năm tính thuế, không phân biệt có phát sinh khấu trừ thuế hay không phát sinh khấu trừ thuế</i></td>
					
				</tr> -->
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_XSBHDCMG">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_XSBHDCMG"/>
			<xsl:call-template name="tkhaiHeader_pluc_01_1_BK_XSBHĐC">
		<xsl:with-param name="mauTKhai" select="'01/BK-XSBHDCMG '"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN CÓ PHÁT SINH DOANH THU'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai 01/ XSBHDCMG-CNKD kê khai vào hồ sơ khai thuế của kỳ tháng/quý cuối cùng trong năm tính thuế)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ tên cá nhân</b></td>
				<td class="align-c"><b>Doanh thu trong năm</b></td>
				<td class="align-c"><b>Mã số thuế/Số định danh cá nhân </b></td>
				<td class="align-c"><b>Doanh thu tính thuế TNCN (chỉ áp dụng cho mục I, II, IV, V)</b></td>
				<td class="align-c"><b>Số thuế TNCN đã khấu trừ trong năm </b></td>
				<td class="align-c"><b>Doanh thu tính thuế GTGT (chỉ áp dụng cho mục I, II, IV,V)</b></td>
				<td class="align-c"><b>Số thuế GTGT phải nộp trong năm (chỉ áp dụng cho mục I, II, IV,V)</b></td>
				
			</tr>
			<tr>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
				<td class="align-c">[08]</td>
				<td class="align-c">[09]</td>
				<td class="align-c">[10]</td>
				<td class="align-c">[11]</td>
				<td class="align-c">[12]</td>
				<td class="align-c">[13]</td>
			</tr>
			<tr>
				<td class="align-c"><b>I</b></td>
				<td colspan="5"><b>Đối với hoạt động đại lý xổ số</b></td>
			</tr>
				<xsl:for-each select="$pl01/XoSo/CTietXoSo">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							 
						</tr>
				</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[09.1]   <xsl:value-of select="ihtkk:formatNumber($pl01/XoSo/ct09_1)"/></b></td>
								<td class="align-r"><b>[10.1]   <xsl:value-of select="ihtkk:formatNumber($pl01/XoSo/ct10_1)"/></b></td>
								<td class="align-r"><b>[11.1]   <xsl:value-of select="ihtkk:formatNumber($pl01/XoSo/ct11_1)"/></b></td>
								<td class="align-r"><b>[12.1]   <xsl:value-of select="ihtkk:formatNumber($pl01/XoSo/ct12_1)"/></b></td>
								<td class="align-r"><b>[13.1]   <xsl:value-of select="ihtkk:formatNumber($pl01/XoSo/ct13_1)"/></b></td>
							</tr>
			<tr>
				<td class="align-c"><b>II</b></td>
				<td colspan="5"><b>Đối với hoạt động đại lý bảo hiểm</b></td>
			</tr>
			<xsl:for-each select="$pl01/BaoHiem/CTietBaoHiem">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							   <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							</tr>
			</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[09.2]   <xsl:value-of select="ihtkk:formatNumber($pl01/BaoHiem/ct09_2)"/></b></td>
								<td class="align-r"><b>[10.2]   <xsl:value-of select="ihtkk:formatNumber($pl01/BaoHiem/ct10_2)"/></b></td>
								<td class="align-r"><b>[11.2]   <xsl:value-of select="ihtkk:formatNumber($pl01/BaoHiem/ct11_2)"/></b></td>
								<td class="align-r"><b>[12.2]   <xsl:value-of select="ihtkk:formatNumber($pl01/BaoHiem/ct12_2)"/></b></td>
								<td class="align-r"><b>[13.2]   <xsl:value-of select="ihtkk:formatNumber($pl01/BaoHiem/ct13_2)"/></b></td>
							</tr>
		
			<tr>
				<td class="align-c"><b>III</b></td>
				<td colspan="5"><b>Đối với hoạt động trả phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác</b></td>
			</tr>
			<xsl:for-each select="$pl01/BHiemNThoBHiemKhongBatBuoc/CTietBaoHiem">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							   <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							</tr>
			</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[09.3]   <xsl:value-of select="ihtkk:formatNumber($pl01/BHiemNThoBHiemKhongBatBuoc/ct09_3)"/></b></td>
								<td class="align-r"><b>[10.3]   <xsl:value-of select="ihtkk:formatNumber($pl01/BHiemNThoBHiemKhongBatBuoc/ct10_3)"/></b></td>
								<td class="align-r"><b>[11.3]   <xsl:value-of select="ihtkk:formatNumber($pl01/BHiemNThoBHiemKhongBatBuoc/ct11_3)"/></b></td>
								<td class="align-r"><b>[12.3]   <xsl:value-of select="ihtkk:formatNumber($pl01/BHiemNThoBHiemKhongBatBuoc/ct12_3)"/></b></td>
								<td class="align-r"><b>[13.3]   <xsl:value-of select="ihtkk:formatNumber($pl01/BHiemNThoBHiemKhongBatBuoc/ct13_3)"/></b></td>
							</tr>
			
			<tr>
				<td class="align-c"><b>IV</b></td>
				<td colspan="5"><b>Đối với hoạt động bán hàng đa cấp</b></td>
			</tr>
			<xsl:for-each select="$pl01/BanHangDC/CTietBanHangDC">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							</tr>
			</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[09.4]   <xsl:value-of select="ihtkk:formatNumber($pl01/BanHangDC/ct09_4)"/></b></td>
								<td class="align-r"><b>[10.4]   <xsl:value-of select="ihtkk:formatNumber($pl01/BanHangDC/ct10_4)"/></b></td>
								<td class="align-r"><b>[11.4]   <xsl:value-of select="ihtkk:formatNumber($pl01/BanHangDC/ct11_4)"/></b></td>
								<td class="align-r"><b>[12.4]   <xsl:value-of select="ihtkk:formatNumber($pl01/BanHangDC/ct12_4)"/></b></td>
								<td class="align-r"><b>[13.4]   <xsl:value-of select="ihtkk:formatNumber($pl01/BanHangDC/ct13_4)"/></b></td>
							</tr>
							<tr>
				<td class="align-c"><b>V</b></td>
				<td colspan="2" class="align-c"><b>TỔNG CỘNG</b></td>
				                
								<td class="align-r"><b>[14]   <xsl:value-of select="ihtkk:formatNumber($pl01/ct14)"/></b></td>
								<td class="align-r"><b>[15]   <xsl:value-of select="ihtkk:formatNumber($pl01/ct15)"/></b></td>
								<td class="align-r"><b>[16]   <xsl:value-of select="ihtkk:formatNumber($pl01/ct16)"/></b></td>
								<td class="align-r"><b>[17]   <xsl:value-of select="ihtkk:formatNumber($pl01/ct17)"/></b></td>
								<td class="align-r"><b>[18]   <xsl:value-of select="ihtkk:formatNumber($pl01/ct18)"/></b></td>
			               </tr>
							
			
		</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_01_giamthue_NQ43">
	</xsl:call-template>
	</xsl:if><table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>