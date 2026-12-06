<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_DS_TNCN_NThay">
<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
			<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
						<br/><b>BẢNG KÊ CHI TIẾT SỐ TIỀN THUẾ ĐÃ NỘP THUẾ THAY </b> 
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">
                            <xsl:value-of select="$moTaBieuMau"/>
                            </span>
							</div>
						</div>
					</td>
						<tr>
	<td class="align-c"><i> (Kèm theo chứng từ nộp NSNN: Số: </i> <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soChungTu"/>, <i>số tham chiếu: </i><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soThamChieu"/>, <i>ngày </i> <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ngay,'dd/mm/yyyy')"/> <i>) </i> 
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[01] </b>Ngày gửi: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd/mm/yyyy')"/>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[02] </b>Lần gửi thứ:<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
					</td>
				</tr>
				</tr>
							</table> 
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td colspan="3">
						<b>[03] Tên người nộp thuế (khấu trừ, nộp thay): </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>		
			</table>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_DS_TNCN_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<!--<br/><span>&#160;&#160;Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./...
	</span>-->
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
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
			<!--	<xsl:if test="$kskthue/ngayKy ">-->
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Ký và ghi rõ họ tên/Ký điện tử)</i>
					</td>
					<!--</xsl:if> -->
				<!--<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center" data-ix-endtag="1"/>
				</xsl:if>-->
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
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
	 
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_DS_TNCN_NThay">
			<xsl:with-param name="mauTKhai" select="'01/BKNT-KTNT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>[05] Số tờ khai/ Số quyết định / Số thông báo/Mã định danh hồ sơ (ID): </b><xsl:value-of select="$tkchinh/Header/ct5"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[06] Kỳ thuế/ Ngày quyết định/Ngày thông báo: </b>
							<xsl:if test="$tkchinh/Header/ct6_kyThue/KyKeKhai != ''"> <xsl:value-of select="$tkchinh/Header/ct6_kyThue/KyKeKhai"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_ngayQD != ''"> <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct6_ngayQD,'dd/mm/yyyy')"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_kyThue/ct6_ngayTB != ''"> <xsl:value-of select="        ihtkk:stringDatetime($tkchinh/Header/ct6_ngayTB,'dd/mm/yyyy')"/>
							 </xsl:if>
						</td>
					</tr>
					<!--	<tr>
						<td colspan="3">
							<b> [07] Tiểu mục (Nội dung khoản nộp NSNN): </b><xsl:value-of select="$tkchinh/Header/ct7_tieuMuc"/>	- Thuế thu nhập từ tiền lương, tiền công
						</td>
					</tr>-->
					<tr>
						<td colspan="3">
							<b>[07] Tổng số tiền đã nộp NSNN:  </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/Header/ct7_soTienDaNop)"/>	
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[08] Tổng số tiền đã nộp thừa kỳ trước (nếu có): </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/Header/ct8_soNopThua)"/>	
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[09] Cơ quan quản lý thu:</b> <xsl:value-of select="$tkchinh/Header/ct9_tenCoQuanThu"/>	
						</td>
					</tr>
					<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[10] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[11] Mã số thuế: </b>
						</td>
					</tr>
					<!--<tr colspan="4">
						<td>
							<b>[13]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[15] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[16]</b> Điện thoại: 
                        </td>
						<td>
							<b>[17]</b> Fax: 
                        </td>
						<td colspan="2">
							<b>[18]</b> E-mail: 
                        </td>
					</tr>-->
					<tr>
						<td colspan="2">
							<b>[12] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                        </td>                    
						<td colspan="2"> Ngày: 
                        </td><br/>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[10] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[11] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<!--<tr colspan="4">
						<td>
							<b>[13]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[15] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[16]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[17]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td colspan="2">
							<b>[18]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>-->
					<tr>
						<td colspan="2">
							<b>[12] </b>Hợp đồng dịch vụ làm thủ tục về thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				</table>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>MST</b></td>
						<td class="align-c"><b>Tên NNT</b></td>
						<td class="align-c"><b>Số tiền đã khấu trừ</b></td>
					     <td class="align-c"><b>Nội dung các khoản nộp NSNN (Tiểu mục)</b></td>
						<td class="align-c"><b>Số tiền đã nộp NSNN</b></td>
						<td class="align-c"><b>Số nộp thừa kỳ trước được bù trừ (nếu có)</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
					</tr>
					<xsl:for-each select="$tkchinh/NoiDungDS/CTietDS">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
							<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4_soKhauTru)"/></td>
							<td class="align-l"><xsl:value-of select="ct5_tenTM"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6_soDaNop)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7_soNopThua)"/></td>
						</tr>
					</xsl:for-each>
					<td class="align-c" colspan="3"><b>Tổng cộng theo tiểu mục </b></td>
						    <td/>
						    <td/>
                           <td/>
                           <td/>
					<xsl:for-each select="$tkchinh/TongTheoTM/CTietTongTheoTM">
							<xsl:variable name="currentRows" select="position()"/>
							<tr> 
						    <td class="align-c" colspan="3"><b><xsl:value-of select="maTM"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCot4TM)"/></b></td>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCot6TM)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCot7TM)"/></b></td>
							</tr>
								</xsl:for-each>	
					<tr>
							<td class="align-c" colspan="3"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot4)"/></b></td>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot6)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot7)"/></b></td>
							</tr>
				</table>
			</div>
				
		</div>
		<xsl:call-template name="tkhaiFooter_DS_TNCN_TT89"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>