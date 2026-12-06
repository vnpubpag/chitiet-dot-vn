<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguPhuLuc">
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
	</xsl:template><xsl:template name="tkhaiHeader_pluc_01_1_BK_TSMH">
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
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
							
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
						<b>[04] Tên tổ chức cung cấp dịch vụ</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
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
 <xsl:template name="tkhaiFooter_01_TSMH">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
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
					Chứng chỉ hành nghề số:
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
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
	                <td><i><b><u>Ghi chú:</u></b> Tờ khai này áp dụng đối với doanh nghiệp bảo hiểm trả phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác theo quy định tại Thông tư này. Đối với doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp trả tiền hoa hồng cho cá nhân trực tiếp ký hợp đồng làm đại lý bán đúng giá theo quy định tại Thông tư hướng dẫn thuế giá trị gia tăng, thuế thu nhập cá nhân và quản lý thuế đối với hộ kinh doanh, cá nhân kinh doanh</i></td>
					
				</tr> -->
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 41/2026/TT-BTC ngày 06 tháng 4 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_TSMH">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_TSMH"/>
			<xsl:call-template name="tkhaiHeader_pluc_01_1_BK_TSMH">
		<xsl:with-param name="mauTKhai" select="'01-1/BK-TSMH'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT SỐ THUẾ ĐÃ KHẤU TRỪ CỦA CÁ NHÂN CƯ TRÚ, CÁ NHÂN KHÔNG CƯ TRÚ VÀ TỔ CHỨC NƯỚC NGOÀI CÓ HOẠT ĐỘNG CHUYỂN NHƯỢNG TÀI SẢN MÃ HÓA'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai 01/TSMH)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ và tên cá nhân/ Tên tổ chức nước ngoài</b></td>
				<td class="align-c"><b>Mã số thuế</b></td>
				<td class="align-c"><b>Số định danh cá nhân (Số CCCD)/ Hộ chiếu/ Giấy tờ định danh của cá nhân (Trường hợp chưa có MST)</b></td>
				<td class="align-c"><b>Quốc tịch</b></td>
				<td class="align-c"><b>Ngày, tháng, năm sinh</b></td>
				<td class="align-c"><b>Quốc gia cư trú thuế</b></td>
				<td class="align-c"><b>Địa chỉ cư trú</b></td>
				<td class="align-c"><b>Mã tài khoản giao dịch của nhà đầu tư</b></td>
				<td class="align-c"><b>Mã tài sản mã hóa</b></td>
			    <td class="align-c"><b>Địa chỉ hợp đồng token (nếu có)</b></td>
				<td class="align-c"><b>Loại giao dịch</b></td>
				<td class="align-c"><b>Thời điểm giao dịch</b></td>
				<td class="align-c"><b>Số lượng tài sản mã hóa chuyển nhượng</b></td>
				<td class="align-c"><b>Giá/doanh thu chuyển nhượng tài sản mã hóa</b></td>
				<td class="align-c"><b>Số thuế đã khấu trừ</b></td>
				<td class="align-c"><b>Thông tin cá nhân kiểm soát</b></td>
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
				<td class="align-c">[14]</td>
				<td class="align-c">[15]</td>
				<td class="align-c">[16]</td>
				<td class="align-c">[17]</td>
				<td class="align-c">[18]</td>
				<td class="align-c">[19]</td>
				<td class="align-c">[20]</td>
				<td class="align-c">[21]</td>
				<td class="align-c">[22]</td>
			</tr>
			<tr>
				<td class="align-c"><b>I</b></td>
				<td colspan="16"><b>Cá nhân cư trú</b></td>
			</tr>
				<xsl:for-each select="$pl01/Canhancutru/CTietCaNhanCuTru">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							   <td class="align-c"><xsl:value-of select="ct09_sogiayto"/></td>
							  <td class="align-r"><xsl:value-of select="ct10_tenquoctich"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct11,'dd/mm/yyyy')"/></td>
							 
							  <td class="align-r"><xsl:value-of select="ct12_tenquocgia"/></td>
							 <td><xsl:value-of select="ct13"/></td>
							 <td><xsl:value-of select="ct14"/></td>
							 <td><xsl:value-of select="ct15"/></td>
							 <td><xsl:value-of select="ct16"/></td>
							 <td><xsl:value-of select="ct17_ten"/></td>
							  <td><xsl:value-of select="ct18"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
							 <td><xsl:value-of select="ct22"/></td>
						</tr>
				</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="12" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[23]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhancutru/ct23)"/></b></td>
								<td class="align-r"><b>[24]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhancutru/ct24)"/></b></td>
								<td class="align-r"><b>[25]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhancutru/ct25)"/></b></td>
								<td/>
							</tr>
			<tr>
				<td class="align-c"><b>II</b></td>
				<td colspan="16"><b>Cá nhân không cư trú</b></td>
			</tr>
			<xsl:for-each select="$pl01/Canhankhongcutru/CTietCaNhanKhongCuTru">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							   <td class="align-c"><xsl:value-of select="ct09_sogiayto"/></td>
							  <td class="align-r"><xsl:value-of select="ct10_tenquoctich"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct11,'dd/mm/yyyy')"/></td>
							 
							  <td class="align-r"><xsl:value-of select="ct12_tenquocgia"/></td>
							 <td><xsl:value-of select="ct13"/></td>
							 <td><xsl:value-of select="ct14"/></td>
							 <td><xsl:value-of select="ct15"/></td>
							 <td><xsl:value-of select="ct16"/></td>
							 <td><xsl:value-of select="ct17_ten"/></td>
							  <td><xsl:value-of select="ct18"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
							 <td><xsl:value-of select="ct22"/></td>
						</tr>
			</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="12" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[23]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhankhongcutru/ct26)"/></b></td>
								<td class="align-r"><b>[24]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhankhongcutru/ct27)"/></b></td>
								<td class="align-r"><b>[25]   <xsl:value-of select="ihtkk:formatNumber($pl01/Canhankhongcutru/ct28)"/></b></td>
								<td/>
							</tr>
		
			<tr>
				<td class="align-c"><b>III</b></td>
				<td colspan="16"><b>Tổ chức nước ngoài</b></td>
			</tr>
			<xsl:for-each select="$pl01/Tochuc/CTietToChuc">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							   <td class="align-c"><xsl:value-of select="ct09_sogiayto"/></td>
							  <td class="align-r"><xsl:value-of select="ct10_tenquoctich"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct11,'dd/mm/yyyy')"/></td>
							 
							  <td class="align-r"><xsl:value-of select="ct12_tenquocgia"/></td>
							 <td><xsl:value-of select="ct13"/></td>
							 <td><xsl:value-of select="ct14"/></td>
							 <td><xsl:value-of select="ct15"/></td>
							 <td><xsl:value-of select="ct16"/></td>
							 <td><xsl:value-of select="ct17_ten"/></td>
							  <td><xsl:value-of select="ct18"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
							 <td><xsl:value-of select="ct22"/></td>
						</tr>
			</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="12" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[23]   <xsl:value-of select="ihtkk:formatNumber($pl01/Tochuc/ct29)"/></b></td>
								<td class="align-r"><b>[24]   <xsl:value-of select="ihtkk:formatNumber($pl01/Tochuc/ct30)"/></b></td>
								<td class="align-r"><b>[25]   <xsl:value-of select="ihtkk:formatNumber($pl01/Tochuc/ct31)"/></b></td>
								<td/>
							</tr>
			
			
							
			
		</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_01_TSMH">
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