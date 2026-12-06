<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_MBAI_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:73%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:27% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính lệ phí: Năm <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
				
		<!-- <tr>
	  	     <td class="align-c">
[<xsl:if test="$tkchinh/ChonToKhai/tkChinhThucLanDau = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/ChonToKhai/tkChinhThucLanDau = '1' ">x</xsl:if>] Khai phí môn bài chính thức lần đầu
			</td>
		</tr>
		<tr>
	  	     <td class="align-c">
[<xsl:if test="$tkchinh/ChonToKhai/boSung_tkChinhThucLanDau = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/ChonToKhai/boSung_tkChinhThucLanDau = '1' ">x</xsl:if>] Khai phí môn bài bổ sung cho tờ khai chính thức lần đầu
			</td>
		</tr>
		
			<tr>
	  	     <td class="align-c">
[<xsl:if test="$tkchinh/ChonToKhai/tkChiNhanhMoiThanhLap = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/ChonToKhai/tkChiNhanhMoiThanhLap = '1' ">x</xsl:if>] Khai phí môn bài  cho chi nhánh mới thành lập
			</td>
		</tr>
				<tr>
	  	     <td class="align-c">
[<xsl:if test="$tkchinh/ChonToKhai/boSung_tkChiNhanhMoiThanhLap = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/ChonToKhai/boSung_tkChiNhanhMoiThanhLap = '1' ">x</xsl:if>] Khai phí môn bài  bổ sung cho tờ khai của các chi nhánh 
			</td>
		</tr> -->
					
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Người nộp lệ phí</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[05] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<!-- <tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr> -->
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[06] Đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3"> <b>[07] Mã số thuế: </b> </td>
					</tr>
					<!-- <tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: 
                        </td>
						<td>
							<b>[18]</b> Fax: 
                        </td>
						<td>
							<b>[19]</b> E-mail: 
                        </td>
					</tr> -->
					<tr>
						<td>
							[08] Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[06] Đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<!-- <tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr> -->
					<tr>
						<td>
							<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<!-- <div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div> -->
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_MBAI_TT80">
		<xsl:with-param name="mauTKhai" select="'01/LPMB'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<div>[09] Khai cho địa điểm kinh doanh mới thành lập trong năm  [<xsl:if test="$tkchinh/ct09 = 'true' ">X</xsl:if> <xsl:if test="$tkchinh/ct09 = '1' "> X </xsl:if>]</div><br/>
		<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div><br/>
		 <table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Tên người nộp lệ phí hoặc tên địa điểm kinh doanh</b></td>
				<td class="align-c"><b>Quận/Huyện</b></td>
				<td class="align-c"><b>Tỉnh/Thành phố</b></td>
				<td class="align-c"><b>Mã số thuế người nộp lệ phí hoặc mã số địa điểm kinh doanh</b></td>
				<td class="align-c"><b>Vốn điều lệ hoặc vốn đầu tư</b></td>
				<td class="align-c"><b>Mức lệ phí môn bài</b></td>
				<td class="align-c"><b>Số tiền lệ phí môn bài phải nộp</b></td>
				<td class="align-c"><b>Số tiền lệ phí môn bài được miễn</b></td>
				<td class="align-c"><b>Trường hợp miễn lệ phí môn bài</b></td>
			 </tr>
			  <tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(3a)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)</b></td>
				<td class="align-c"><b>(8)</b></td>
				<td class="align-c"><b>(9)</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b> 1</b></td>
				<td class="align-l" colspan="9"><b>Người nộp lệ phí môn bài</b></td>
			 </tr>
			 <tr>
				<td class="align-c"/>
				<td class="align-l"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct2"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct3_ten"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct3a_ten"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct4"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct5"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct6"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct7"/></td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct8"/></td>
				<td class="align-l"><xsl:value-of select="$tkchinh/NguoiNopLPMB/ct9_ten"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>2</b></td>
				<td class="align-l" colspan="9"><b>Địa điểm kinh doanh</b> (ghi rõ tên)</td>
			 </tr>
			 <xsl:for-each select="$tkchinh/DiaDiemKD/DiaDiemKinhDoanh">
					<!-- <xsl:variable name="currentRows" select='position()' /> -->
			<tr>
				<!-- <td class="align-c"><xsl:value-of select="$currentRows" /></td> -->
				<td class="align-r"/>
				<td class="align-l"><xsl:value-of select="ct2"/></td>
				<td class="align-l"><xsl:value-of select="ct3_ten"/></td>
				<td class="align-l"><xsl:value-of select="ct3a_ten"/></td>
				<td class="align-l"><xsl:value-of select="ct4"/></td>
				<td class="number align-r"><xsl:value-of select="ct5"/></td>
				<td class="number align-r"><xsl:value-of select="ct6"/></td>
				<td class="number align-r"><xsl:value-of select="ct7"/></td>
				<td class="number align-r"><xsl:value-of select="ct8"/></td>
				<td class="align-l"><xsl:value-of select="ct9_ten"/></td>
			</tr>
			</xsl:for-each>
			<tr>
				<td class="align-c"/>
				<td class="align-l" colspan="6"><b>Tổng cộng các địa điểm kinh doanh: </b></td>
				<!-- <td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/> -->
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/tongcong_ddkd"/></b></td>
				<td class="align-c"/>
				<td class="align-c"/>
			</tr>  
			<tr>
				<td class="align-c"/>
				<td class="align-l" colspan="6"><b>Tổng cộng: </b></td>
				<!-- <td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/>
				<td class="align-c" data-ix-endtag="1"/> -->
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/tong"/></b></td>
				<td class="align-c"/>
				<td class="align-c"/>
			</tr>
		</table>
		</div>
       </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	   
	 <xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>	 
	</xsl:template>		
</xsl:stylesheet>