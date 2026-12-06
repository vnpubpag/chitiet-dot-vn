<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_DS_TNCN">
		<!--<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>-->
		<div class="header_div">
			<!--<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> 
				
			</table> -->
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
				<td class="align-c">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					
				<tr>
					<td class="align-c"><b>DANH SÁCH CHI TIẾT SỐ TIỀN NỘP THUẾ TNCN ÐÃ NỘP THAY CHO TỪNG CÁ NHÂN</b> 
					</td>
				</tr>
					<td class="align-c"><i> (Kèm theo chứng từ nộp NSNN: Số: </i> <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soChungTu"/>, <i>số tham chiếu: </i><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soThamChieu"/>, <i>ngày </i> <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ngay,'dd/mm/yyyy')"/> <i>) </i> 
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[01] </b>Ngày lập: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd/mm/yyyy')"/>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[02] </b>Lần gửi thứ:<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
					</td>
				</tr>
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
				<!--<tr>
					<td>
						<b>3. Địa chỉ: </b>  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b data-ix-endtag="1"/> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<tr data-ix-endtag="1"/>
					<td>
						<b data-ix-endtag="1"/> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>-->
			</table>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_DS_TNCN">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<!--<br/><span>&#160;&#160;Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./...
	</span>-->
	<div class="footer_div">
		<table>
		<tr>
				<td width="33%">
					<br/>
					<b/>
				</td>
				<td width="33%" class="align-c">
				<b>NGƯỜI NỘP TIỀN</b>
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				<br/>
				</td>
								<td width="33%">
					<br/>
					<b/>
				</td>
				<td width="33%"/>
				
			</tr>
		
			<tr>
				
				<td width="33%" style="text-align:center">
					<b>Người nộp tiền</b><br/> 					
		    <xsl:value-of select="$tkchinh/nguoiNopTien"/> <br/> <br/>	
				<!--<td  width="15%" data-ix-endtag="1"/>-->
				
					 <br/> <br/>
					
				</td>
					<td width="33%" style="text-align:center">
					<b>Kế toán trưởng</b><br/> 					
		    <xsl:value-of select="$tkchinh/keToanTruong"/> <br/> <br/>	
				<!--<td  width="15%" data-ix-endtag="1"/>-->
				
					 <br/> <br/>
					
				</td>
					<td width="33%" style="text-align:center">
					<b>Thủ trưởng đơn vị</b><br/> 					
		    <xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/> <br/> <br/>	
				<!--<td  width="15%" data-ix-endtag="1"/>-->
				
					 <br/> <br/>
					
				</td>
				<!--<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center" data-ix-endtag="1"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td  width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>-->
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
	 
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<!--<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo công văn số 1912/TCT-KK ngày 02/06/2021 của Tổng cục Thuế'"/>-->
		<xsl:call-template name="tkhaiHeader_DS_TNCN">
			<!--<xsl:with-param name="mauTKhai"   select="'01/DS-TK'"/>-->
			<!--<xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/>-->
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
						<tr>
						<td colspan="3">
							<b> [07] Tiểu mục (Nội dung khoản nộp NSNN): </b><xsl:value-of select="$tkchinh/Header/ct7_tieuMuc"/>	- Thuế thu nhập từ tiền lương, tiền công
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[08] Tổng số tiền đã nộp NSNN:  </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/Header/ct8_soTienDaNop)"/>	
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[09] Tổng số tiền đã nộp thừa kỳ trước (nếu có): </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/Header/ct9_soNopThua)"/>	
						</td>
					</tr>
				</table>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>MST</b></td>
						<td class="align-c"><b>Tên NNT</b></td>
						<td class="align-c"><b>Số tiền đã khấu trừ</b></td>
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
					</tr>
					<xsl:for-each select="$tkchinh/NoiDungDS/CTietDS">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
							<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4_soKhauTru)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soDaNop)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6_soNopThua)"/></td>
						</tr>
					</xsl:for-each>
					<tr>
							<td class="align-c" colspan="3"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDS/tongCot4)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDS/tongCot5)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDS/tongCot6)"/></b></td>
							</tr>
				</table>
			</div>
				
		</div>
		<xsl:call-template name="tkhaiFooter_DS_TNCN"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>