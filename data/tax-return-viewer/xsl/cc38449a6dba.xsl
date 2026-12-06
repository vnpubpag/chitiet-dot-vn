<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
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
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_XSBHDCMG_CNKD">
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
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							[01a]<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='Q'">
							[01b]<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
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
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): : </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							<b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							  Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
					
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): : </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2"><b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số   Ngày:</td>
					</tr>
				</xsl:if>
				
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="soPSinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoPSinhTKy"/>
		<xsl:variable name="SoLKe" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoLuyKe"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_XSBHDCMG_CNKD">
		<xsl:with-param name="mauTKhai" select="'01/XSBHDCMG-CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức khấu trừ thuế, khai thay, nộp thay thuế đối với hoạt động đại lý bán đúng giá bảo hiểm, xổ số, bán hàng đa cấp, hoạt động môi giới; doanh nghiệp bảo hiểm trả phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác) '"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Số phát sinh trong kỳ</b></td>
						<td class="align-c"><b>Số luỹ kế</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>I</b></td>
						<td colspan="4"><b>Doanh thu từ hoạt động đại lý xổ số</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng doanh thu trả trong kỳ</td>
						<td class="align-c"><b>[09]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct09)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct09)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng doanh thu tính thuế TNCN</td>
						<td class="align-c"><b>[10]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct10)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct10)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Tổng số thuế thu TNCN đã khấu trừ </td>
						<td class="align-c"><b>[11]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct11)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct11)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tổng doanh thu tính thuế GTGT</td>
						<td class="align-c"><b>[12]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct12)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct12)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng số thuế giá trị gia tăng phải nộp</td>
						<td class="align-c"><b>[13]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct13)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct13)"/></td>
					</tr>
					
					<tr>
						<td class="align-c"><b>II</b></td>
						<td colspan="4"><b>Doanh thu từ hoạt động đại lý bảo hiểm</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng doanh thu trả trong kỳ</td>
						<td class="align-c"><b>[14]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct14)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct14)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng doanh thu tính thuế TNCN</td>
						<td class="align-c"><b>[15]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct15)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct15)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Tổng doanh thu tính thuế GTGT</td>
						<td class="align-c"><b>[16]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct16)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct16)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[17]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct17)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct17)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng số thuế giá trị gia tăng phải nộp</td>
						<td class="align-c"><b>[18]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct18)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct18)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>III</b></td>
						<td colspan="4"><b>Thu nhập từ tiền phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng thu nhập trả trong kỳ </td>
						<td class="align-c"><b>[19]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct19)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct19)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[20]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct20)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct20)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>IV</b></td>
						<td colspan="4"><b>Doanh thu từ hoạt động bán hàng đa cấp</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng doanh thu trả trong kỳ</td>
						<td class="align-c"><b>[21]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct21)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct21)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng doanh thu tính thuế TNCN</td>
						<td class="align-c"><b>[22]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct22)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct22)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[23]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct23)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct23)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tổng doanh thu tính thuế GTGT</td>
						<td class="align-c"><b>[24]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct24)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct24)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng số thuế giá trị gia tăng phải nộp</td>
						<td class="align-c"><b>[25]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct25)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct25)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>V</b></td>
						<td colspan="4"><b>Doanh thu từ hoạt động môi giới</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng doanh thu trả trong kỳ</td>
						<td class="align-c"><b>[26]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct26)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct26)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng doanh thu tính thuế TNCN</td>
						<td class="align-c"><b>[27]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct27)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct27)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[28]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct28)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct28)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tổng doanh thu tính thuế GTGT</td>
						<td class="align-c"><b>[29]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct29)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct29)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng số thuế giá trị gia tăng phải nộp</td>
						<td class="align-c"><b>[30]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct30)"/> </td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct30)"/></td>
					</tr>
					<!-- <tr>
						<td class="align-c"><b>V</b></td>
						<td><b>Tổng số thuế TNCN đã khấu trừ[23]=[11]+[15]+[18]+[22]</b></td>
						<td class="align-c"><b>[23]</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($soPSinh/ct23)"/></b> </td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($SoLKe/ct23)"/></b></td>
					</tr> -->
				</table>
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_01_giamthue_NQ43"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

	</xsl:template>		
</xsl:stylesheet>