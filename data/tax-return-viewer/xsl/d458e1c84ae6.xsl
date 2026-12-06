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
	</xsl:template><xsl:template name="tkhaiHeader-pluc-05QTT_tt89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
					<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				
				<tr>
					<td class="mtatentkhai">
						<div style="width:100% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>:  
						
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
			<br/>
			<table class="ttinnnt_table">
			
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				
				
				<tr>
					<td class="align-l"><b>[05] </b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				
			
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_05QTT_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%" class="align-c">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td width="25%">
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/>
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
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05_1_BK_QTT">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05_1_BK_QTT"/>
			<xsl:call-template name="tkhaiHeader-pluc-05QTT_tt89">
		<xsl:with-param name="mauTKhai" select="'05-1/BK-QTT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN THUỘC DIỆN TÍNH THUẾ THEO BIỂU LŨY TIẾN TỪNG PHẦN'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập cá nhân mẫu số 05/QTT-TNCN)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
			
							
					<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<br/>
					<div>     <b>Trường hợp cá nhân có thu nhập từ tiền lương, tiền công thuộc diện tính thuế theo biểu thuế lũy tiến từng phần:</b> </div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Họ và tên</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
							
							<td class="align-c" rowspan="2"><b>Số ĐDCN/ Hộ chiếu(trường hợp chưa có MST)</b></td>
							<td class="align-c" rowspan="2"><b>Cá nhân uỷ quyền quyết toán thay</b></td>
							<td class="align-c" rowspan="2"><b>CN nước ngoài ủy quyền quyết toán dưới 12 tháng</b></td>	
							<td class="align-c" colspan="3"><b>Thu nhập chịu thuế (TNCT)</b></td>
							<td class="align-c" colspan="5"><b>Các khoản giảm trừ</b></td>
							<td class="align-c" rowspan="2"><b>Thu nhập tính thuế</b></td>
							<td class="align-c" rowspan="2"><b>Tổng số thuế TNCN đã khấu trừ</b></td>
							<td class="align-c" colspan="3"><b>Chi tiết kết quả quyết toán thay cho cá nhân nộp thuế</b></td>
							<td class="align-c" rowspan="2"><b>Cá nhân có số thuế được miễn do có số thuế còn phải nộp từ 50.000 đồng trở xuống</b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="1">Tổng thu nhập chịu thuế phát sinh trong tháng</td>
							<!-- <td class="align-c" colspan="1">Trong đó: TNCT tại tổ chức trước khi điều chuyển (trường hợp có đánh dấu vào chỉ tiêu [04] tại Tờ khai 05/QTT-TNCN)</td> -->
							<td class="align-c" rowspan="1">Trong đó: thu nhập chịu thuế được miễn theo Hiệp định</td>
							<td class="align-c" rowspan="1">Trong đó: thu nhập chịu thuế được miễn theo quy định của Hợp đồng dầu khí</td>
							<td class="align-c" rowspan="1"><b>Số lượng NPT tính giảm trừ</b></td>
							<td class="align-c" rowspan="1"><b>Tổng số tiền  giảm trừ gia cảnh</b></td>
							<td class="align-c" rowspan="1"><b>Từ thiện, nhân đạo, khuyến học</b></td>
							<td class="align-c" rowspan="1"><b>Bảo hiểm được trừ</b></td>
							<td class="align-c" rowspan="1"><b>Quĩ hưu trí tự nguyện được trừ</b></td>
							<td class="align-c" rowspan="1">Tổng số thuế phải nộp</td>
							<td class="align-c" rowspan="1">Số thuế đã nộp thừa</td>
							<!-- <td class="align-c" rowspan="1">Tổng số thuế phải nộp</td>
							<td class="align-c" rowspan="1">Số thuế đã nộp thừa</td> -->
							<td class="align-c" rowspan="1">Số thuế còn phải nộp</td>
						</tr>
						<tr>
							<td class="align-c"><b>[06]</b></td>
							<td class="align-c"><b>[07]</b></td>
							<td class="align-c"><b>[08]</b></td>
							<!-- <td class="align-c"><b data-ix-endtag="1"/></td> -->
							<td class="align-c"><b>[09]</b></td>
							<td class="align-c"><b>[10]</b></td>
							<td class="align-c"><b>[11]</b></td>
							<td class="align-c"><b>[12]</b></td>
							<td class="align-c"><b>[13]</b></td>
							<td class="align-c"><b>[14]</b></td>
							<td class="align-c"><b>[15]</b></td>
							<td class="align-c"><b>[16]</b></td>
							<td class="align-c"><b>[17]</b></td>
							<td class="align-c"><b>[18]</b></td>
							<td class="align-c"><b>[19]</b></td>
							<td class="align-c"><b>[20]</b></td>
							<td class="align-c"><b>[21]</b></td>
							<td class="align-c"><b>[22]</b></td>
							<td class="align-c"><b>[23]</b></td>
							<td class="align-c"><b>[24]</b></td>
							<td class="align-c"><b>[25]</b></td>
							<!-- <td class="align-c"><b>[26]</b></td>
							<td class="align-c"><b>[27]</b></td> -->
						</tr>
						
						<xsl:for-each select="$pl01/CNTienCongTienLuong/BKeCTietCNhan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-c"><xsl:value-of select="ct09"/></td>
							  <td class="align-c">[<xsl:if test="ct10='true' or ct10='1'">x</xsl:if>]</td>
							  <td class="align-c">[<xsl:if test="ct11='true' or ct11='1'">x</xsl:if>]</td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct18)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct22)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct23)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct24)"/></td>
							  <!-- <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct25)" /></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct26)" /></td> -->
							  <td class="align-c">[<xsl:if test="ct26='true' or ct26='1'">x</xsl:if>]</td>
							 
							</tr>
						</xsl:for-each>
						<tr>
							<td class="align-c" colspan="6"><b>Tổng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct26)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct27)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct28)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct29)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct30)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct31)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct32)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct33)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct34)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct35)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct36)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct37)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct38)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/CNTienCongTienLuong/ct39)"/></b></td>
							<!-- <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct40)" /></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct41)" /></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct42)" /></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct43)" /></b></td> -->
						</tr>
					</table>
					<div>     <b>Trường hợp cá nhân thuộc diện điều chuyển (tổ chức có đánh dấu vào chỉ tiêu [04] trên Tờ khai 05/QTT-TNCN:</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Họ và tên</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
							
							<td class="align-c" rowspan="2"><b>Số ĐDCN/ Hộ chiếu(trường hợp chưa có MST)</b></td>
							<td class="align-c" colspan="3"><b>Thu nhập chịu thuế (TNCT) tại tổ chức trước khi điều chuyển</b></td>
							<td class="align-c" colspan="3"><b>Các khoản giảm trừ tại tổ chức trước khi điều chuyển</b></td>
							<td class="align-c" rowspan="2"><b>Thu nhập tính thuế</b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="1">Tổng thu nhập chịu thuế</td>
							<td class="align-c" rowspan="1">Trong đó: thu nhập chịu thuế được miễn theo Hiệp định</td>
							<td class="align-c" rowspan="1">Trong đó: thu nhập chịu thuế được miễn theo quy định của Hợp đồng dầu khí</td>
							<td class="align-c" rowspan="1"><b>Từ thiện, nhân đạo, khuyến học</b></td>
							<td class="align-c" rowspan="1"><b>Bảo hiểm được trừ</b></td>
							<td class="align-c" rowspan="1"><b>Quĩ hưu trí tự nguyện được trừ</b></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>[40]</b></td>
							<td class="align-c"><b>[41]</b></td>
							<td class="align-c"><b>[42]</b></td>
							<td class="align-c"><b>[43]</b></td>
							<td class="align-c"><b>[44]</b></td>
							<td class="align-c"><b>[45]</b></td>
							<td class="align-c"><b>[46]</b></td>
							<td class="align-c"><b>[47]</b></td>
							<td class="align-c"><b>[48]</b></td>
							<td class="align-c"><b>[49]</b></td>
							<td class="align-c"><b>[50]</b></td>
						</tr>
						
						<xsl:for-each select="$pl01/CNThuocDienDC/BKeCTietCNhan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct41"/></td>
							  <td class="align-c"><xsl:value-of select="ct42"/></td>
							  <td class="align-c"><xsl:value-of select="ct43"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct44)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct45)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct46)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct47)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct48)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct49)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct50)"/></td>
							  
							</tr>
						</xsl:for-each>
					</table>
					<div>     <b>Trường hợp cá nhân có khoản thu nhập được miễn thuế hoặc có số thuế được miễn theo quy định của pháp luật thuế thu nhập cá nhân:</b> </div>	<br/>
					
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Họ và tên</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Số ĐDCN/ Hộ chiếu(trường hợp chưa có MST)</b></td>
							<td class="align-c"><b>Thu nhập được miễn từ thực hiện nhiệm vụ khoa học, công nghệ và đổi mới sáng tạo</b></td>
							<td class="align-c"><b>Thu nhập được miễn của chuyên gia hỗ trợ khởi nghiệp sáng tạo theo quy định</b></td>
							<td class="align-c"><b>Thu nhập được miễn khác</b></td>
							<td class="align-c"><b>Thu nhập của cá nhân là nhân lực công nghiệp công nghệ số chất lượng cao </b></td>
							<td class="align-c"><b>Thu nhập của cá nhân là nhân lực công nghệ cao</b></td>
							<td class="align-c"><b>Số thuế được miễn của cá nhân là là nhân lực công nghiệp công nghệ số chất lượng cao </b></td>
							<td class="align-c"><b>Số thuế được miễn của cá nhân là là nhân lực công nghệ cao </b></td>
						</tr>
						
						<tr>
							<td class="align-c"><b>[51]</b></td>
							<td class="align-c"><b>[52]</b></td>
							<td class="align-c"><b>[53]</b></td>
							<td class="align-c"><b>[54]</b></td>
							<td class="align-c"><b>[55]</b></td>
							<td class="align-c"><b>[56]</b></td>
							<td class="align-c"><b>[57]</b></td>
							<td class="align-c"><b>[58]</b></td>
							<td class="align-c"><b>[59]</b></td>
							<td class="align-c"><b>[60]</b></td>
							<td class="align-c"><b>[61]</b></td>
						</tr>
						
						<xsl:for-each select="$pl01/CNMienThue/BKeCTietCNhan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct52"/></td>
							  <td class="align-c"><xsl:value-of select="ct53"/></td>
							  <td class="align-c"><xsl:value-of select="ct54"/></td>
							  
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct55)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct56)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct57)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct58)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct59)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct60)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct61)"/></td>
							  
							</tr>
						</xsl:for-each>
					</table>
				<!-- 	<div><i>(TNCT: Thu nhập chịu thuế; TNCN: thu nhập cá nhân; NPT: người phụ thuộc; SĐDCN: Số định danh cá nhân)</i></div> -->
				</div>
			</div>
		</xsl:if>
<table style="page-break-inside: avoid;">
<tr>
<td>		   
	 <xsl:call-template name="tkhaiFooter_05QTT_TT89"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		 
	</xsl:template>		
</xsl:stylesheet>