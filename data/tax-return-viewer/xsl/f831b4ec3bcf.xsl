<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_TB_chuyen_LN_ra_NN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<br/>
						Năm: <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>
						<br/>
					</td>
				</tr>				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TB_Chuyen_LN_ra_NN">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và xin chịu hoàn toàn trách nhiệm trước pháp luật về những thông tin đã thông báo.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="35%" class="align-c">
					<br/>
					<b>NHÀ ĐẦU TƯ NƯỚC NGOÀI</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="35%" class="align-c">
					Ký tên, đóng dấu (ghi rõ chức vụ)<br/> <br/>
					(Trường hợp ủy viên cho Doanh nghiệp thì không cần ký)
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>ĐẠI DIỆN HỢP PHÁP CỦA DOANH NGHIỆP</b>
					<br/>
					<i>Ký tên, đóng dấu (ghi rõ chức vụ)</i>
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
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư 186/2010/TT-BTC ngày 18 tháng 11 năm 2010 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_TB_chuyen_LN_ra_NN">
			<xsl:with-param name="mauTKhai" select="''"/>
			<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 186/2010/TT-BTC ngày 18 tháng 11 năm 2010 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td colspan="3">
						1. Tên nhà đầu tư nước ngoài: <xsl:value-of select="$tkchinh/ten_nha_dau_tu_NN"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						   Quốc tịch: <xsl:value-of select="$tkchinh/ten_quoc_gia"/>
					</td>
				</tr>
				<tr>
						<td class="align-l">
						   Tổ chức                     
							<xsl:if test="$tkchinh/to_chuc= 'true'">   [X]</xsl:if>
						    <xsl:if test="$tkchinh/to_chuc= 'false'">   [ ]</xsl:if>
							<xsl:if test="$tkchinh/to_chuc= '1'">   [X]</xsl:if>
						    <xsl:if test="$tkchinh/to_chuc= '0'">   [ ]</xsl:if>

						            Cá nhân            
							<xsl:if test="$tkchinh/ca_nhan= 'true'">   [X]</xsl:if>
						    <xsl:if test="$tkchinh/ca_nhan= 'false'">   [ ]</xsl:if>
							<xsl:if test="$tkchinh/ca_nhan= '1'">   [X]</xsl:if>
						    <xsl:if test="$tkchinh/ca_nhan= '0'">   [ ]</xsl:if>
						</td>
				</tr>
				<tr>
					<td colspan="3">
						2. Tên doanh nghiệp nhà đầu tư nước ngoài tham gia đầu tư vốn: <xsl:value-of select="$tkchinh/ten_DN"/>
					</td>
				</tr>
				<tr>
					<td>
						   Giấy phép đầu tư số:  <xsl:value-of select="$tkchinh/giay_phep_dau_tu"/>
					</td>
				</tr>
				<tr>
					<td>
						   Ngày: <xsl:value-of select="$tkchinh/ngay"/>
					</td>
				</tr>
				<tr>
					<td>
						   Địa chỉ trụ sở của doanh nghiệp: <xsl:value-of select="$tkchinh/dia_chi_DN"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						   Mã số thuế: 
						<xsl:value-of select="$tkchinh/mst_DN"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						3. Phần đăng ký lợi nhuận chuyển ra nước ngoài của nhà đầu tư:
					</td>
				</tr>
				<tr>
					<td colspan="3" class="align-r">
						Đơn vị tiền: <xsl:value-of select="$tkchinh/ten_DonVi_3"/>
					</td>
				</tr>
				<table class="tkhai_table">
				<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Số lợi nhuận</b></td>
				</tr>
				<tr>
						<td class="align-c"><b>I</b></td>
						<td class="align-l"><b>Số lợi nhuận được chia hoặc thu được trong kỳ</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/loi_nhuan_trong_ky)"/></b></td>	
				</tr>
				<tr>
						<td class="align-c">1</td>
						<td class="align-l">Lợi nhuận được chia hoặc thu được từ hoạt động đầu tư</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/loi_nhuan_tu_dau_tu)"/></td>
				</tr>
				<tr>
					<xsl:for-each select="$tkchinh/ChiTietLoiNhuan/NDungLoiNhuanTuDauTu">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="stt"/></td>
							<td class="align-l"><xsl:value-of select="chi_tieu"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_loi_nhuan)"/></td>
						</tr>
					</xsl:for-each>
				</tr>
				<tr>
						<td class="align-c">2</td>
						<td class="align-l">Lợi nhuận thu được khác</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/loi_nhuan_khac)"/></td>	
				</tr>
				<tr>
						<td class="align-c"><b>II</b></td>
						<td class="align-l"><b>Số lợi nhuận đã sử dụng</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/loi_nhuan_da_su_dung)"/></b></td>
				</tr>
				<tr>
						<td class="align-c">1</td>
						<td class="align-l">Tái đầu tư</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/tai_dau_tu)"/></td>	
				</tr>
				<tr>
						<td class="align-c">2</td>
						<td class="align-l">Sử dụng vào mục đích khác</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/su_dung_muc_dich_khac)"/></td>	
				</tr>
				<xsl:for-each select="$tkchinh/ChiTietLoiNhuan/NDungLoiNhuanDaSuDung">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="stt"/></td>
							<td class="align-l"><xsl:value-of select="chi_tieu"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_loi_nhuan)"/></td>
						</tr>
					</xsl:for-each>
				<tr>
						<td class="align-c"><b>III</b></td>
						<td class="align-l"><b>Số lợi nhuận chuyển kỳ này</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietLoiNhuan/loi_nhuan_chuyen_ky_nay)"/></b></td>
				</tr>
				</table>
				<table>
				<tr>
					<td colspan="3">
					<br/>
						4. Số lợi nhuận đề nghị chuyển ra nước ngoài lần này:
					</td>
				</tr>
				<tr>
					<td colspan="3">
						   - Bằng tiền (của nước nào):   <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_tien_chuyen_NN)"/>    <xsl:value-of select="$tkchinh/ten_DonVi_4"/>
					</td>
				</tr>
				</table>
				<tr>
					<td colspan="3">
						   - Bằng hiện vật (tên hàng hóa, số lượng, khối lượng, giá trị): 
						<br/>
					</td>
				</tr>
				<br/>
				<table class="tkhai_table">
				<tr>
						<td class="align-c" rowspan="2"><b>Tên hàng hóa</b></td>
						<td class="align-c" rowspan="2"><b>Số lượng/Khối lượng</b></td>
						<td class="align-c" colspan="2"><b>Giá trị</b></td>	
				</tr>
					<tr>
						<td class="align-c"><b>Số tiền</b></td>
						<td class="align-c"><b>Đơn vị tiền</b></td>
					</tr>
				<tr>
							<td class="align-l"><xsl:value-of select="$tkchinh/ChiTietHienVat/ten_hang_hoa"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietHienVat/so_luong)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietHienVat/so_tien)"/></td>
							<td class="align-c"><xsl:value-of select="$tkchinh/ChiTietHienVat/ten_DonVi_5"/></td>
						</tr>
				</table>
				<tr>
					<td colspan="3">
					<br/>
						Nếu chuyển bằng tiền, được rút từ tài khoản số    <xsl:value-of select="$tkchinh/so_tai_khoan"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						  tại Ngân hàng    <xsl:value-of select="$tkchinh/ngan_hang"/>
					</td>
				</tr>
			</table>
			</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_TB_Chuyen_LN_ra_NN"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>